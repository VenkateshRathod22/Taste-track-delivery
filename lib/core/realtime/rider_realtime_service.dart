import 'dart:async';

import 'package:get/get.dart';
import 'package:rapidmart_realtime/rapidmart_realtime.dart';

import '../config/api_config.dart';
import '../network/api_client.dart';
import '../network/http_client.dart';
import '../session/session_store.dart';
import '../state/rider_state.dart';

/// The rider's live feeds (docs/REALTIME.md), over Reverb or Pusher through
/// the shared `rapidmart_realtime` client:
///
/// - `private-rider.{id}` — this rider's jobs: assigned by support,
///   unassigned, cancelled, sent back to the customer, every status move;
/// - the zone's pool (`private-dispatch.zone.{id}`, or the market's for a
///   rider without a zone) — jobs entering it refresh the list, jobs another
///   rider took leave it at once ("taken by another rider");
/// - the chat channel of every order on the road.
///
/// Everything is routed into [RiderState]'s hooks, the same ones FCM uses.
/// Offers keep ringing from the push (it carries the expiry); realtime makes
/// the list and "taken" instant. Polling stays as the backstop, slower while
/// [isLive].
class RiderRealtimeService extends GetxService {
  RiderRealtimeService({RealtimeClient? client, SessionStore? session}) {
    _session = session ?? Get.find<SessionStore>();
    this.client = client ??
        RealtimeClient(
          loadConfig: _fetchConfig,
          accessToken: () => _session.accessToken,
          httpClient: newHttpClient(),
        );
  }

  late final SessionStore _session;
  late final RealtimeClient client;
  late final RealtimeUserFeed _feed = RealtimeUserFeed(client, onEvent: handleEvent);
  late final RealtimeLifecycleObserver _lifecycle = RealtimeLifecycleObserver(client);
  final _chats = <String, StreamSubscription<RealtimeEvent>>{};
  StreamSubscription<void>? _reconnects;
  Worker? _profileWorker;
  Worker? _jobsWorker;
  String? _profileKey;
  bool _started = false;

  /// True while the socket is up.
  final isLive = false.obs;

  RiderState? get _state => Get.isRegistered<RiderState>() ? Get.find<RiderState>() : null;

  int? get _me => _session.user?.id;

  static Future<RealtimeConfig> _fetchConfig() async {
    try {
      final json = await ApiClient().get('/api/realtime/config');
      return RealtimeConfig.fromJson(json, apiBaseUrl: ApiConfig.baseUrl);
    } catch (_) {
      return const RealtimeConfig.disabled();
    }
  }

  @override
  void onInit() {
    super.onInit();
    client.state.addListener(_syncLive);
    // Catch up on whatever was missed while the socket was down.
    _reconnects = client.reconnected.listen((_) => _state?.onPoolChanged());
    _lifecycle.attach();
  }

  void _syncLive() {
    isLive.value = client.isConnected;
    _state?.setRealtimeLive(client.isConnected);
  }

  /// Signed in and in the main shell. Safe to call again (each time the
  /// shell shows): only the first call opens the feeds.
  Future<void> start() async {
    if (_started || _session.accessToken == null) return;
    _started = true;
    final state = _state;
    if (state != null) {
      // Approval or a zone change moves the rider to another pool.
      _profileKey = _keyOf(state);
      _profileWorker = ever(state.profile, (_) {
        final key = _keyOf(state);
        if (key == _profileKey) return;
        _profileKey = key;
        unawaited(_feed.restart());
      });
      _jobsWorker = ever(state.active, (_) => _syncChats(state));
      _syncChats(state);
    }
    await _feed.start();
  }

  static String _keyOf(RiderState state) {
    final profile = state.profile.value;
    return '${profile?.status}:${profile?.zoneId}';
  }

  /// Sign-out: close everything so the next rider starts clean.
  Future<void> stop() async {
    _started = false;
    _profileWorker?.dispose();
    _jobsWorker?.dispose();
    _profileWorker = null;
    _jobsWorker = null;
    for (final chat in _chats.values) {
      unawaited(chat.cancel());
    }
    _chats.clear();
    await _feed.stop();
    await client.disconnect();
    isLive.value = false;
  }

  /// One chat channel per order on the road (parcels have no chat).
  void _syncChats(RiderState state) {
    final wanted = {
      for (final job in state.carrying)
        if (!job.isParcel) RealtimeChannels.chat(job.serverId),
    };
    for (final channel in _chats.keys.toList()) {
      if (!wanted.contains(channel)) unawaited(_chats.remove(channel)?.cancel());
    }
    for (final channel in wanted) {
      _chats[channel] ??= client.subscribe(channel).listen(handleEvent);
    }
  }

  /// One event from any of the rider's channels (public for tests).
  void handleEvent(RealtimeEvent event) {
    final state = _state;
    if (state == null) return;

    if (event.name == RealtimeEvents.chatMessage) {
      final sender = (event.data['message'] as Map?)?['sender_id'];
      if (sender != _me) state.onChatMessage(event.intField('order_id'));
      return;
    }

    final pool = event.channel.startsWith('private-dispatch.');
    final id = event.intField('id');
    if (id == null) return;

    if (event.name == RealtimeEvents.parcelUpdated) {
      _onParcel(state, event, -id, pool);
      return;
    }
    if (!event.isOrderEvent) return;

    final riderId = event.intField('rider_id');
    final status = event.stringField('status');
    final closed = status == 'cancelled' || status == 'rejected';

    if (pool) {
      switch (event.name) {
        case RealtimeEvents.orderRiderAssigned when riderId != null && riderId != _me:
          state.onJobTaken(id);
        case RealtimeEvents.orderStatusChanged when closed && riderId == null:
          state.onJobTaken(id, cancelled: true);
        default:
          // A job entered (or came back to) the pool.
          state.onPoolChanged();
      }
      return;
    }

    // This rider's own channel.
    switch (event.name) {
      case RealtimeEvents.orderRiderUnassigned
          when event.intField('previous_rider_id') == _me && event.stringField('by') != 'rider':
        unawaited(state.onJobUnassigned(id));
      case RealtimeEvents.orderRiderAssigned when riderId == _me && event.stringField('rider_status') == 'assigned':
        unawaited(state.onJobAssigned(id));
      case RealtimeEvents.orderStatusChanged when closed && riderId == _me:
        unawaited(state.onJobCancelled(id));
      case RealtimeEvents.orderUpdated when event.stringField('reason') == 'delivery_retry':
        unawaited(state.onRetryDelivery(id));
      default:
        state.onPoolChanged(); // Refreshes the rider's jobs too.
    }
  }

  void _onParcel(RiderState state, RealtimeEvent event, int jobId, bool pool) {
    final riderId = event.intField('rider_id');
    final previous = event.intField('previous_rider_id');
    final status = event.stringField('status');

    if (pool && riderId != null && riderId != _me) {
      state.onJobTaken(jobId);
    } else if (pool && status == 'cancelled' && riderId == null) {
      state.onJobTaken(jobId, cancelled: true);
    } else if (!pool && previous == _me && riderId != _me) {
      unawaited(state.onJobUnassigned(jobId));
    } else if (!pool && status == 'cancelled' && riderId == _me) {
      unawaited(state.onJobCancelled(jobId));
    } else {
      state.onPoolChanged();
    }
  }

  @override
  void onClose() {
    unawaited(_reconnects?.cancel());
    client.state.removeListener(_syncLive);
    _lifecycle.detach();
    unawaited(stop());
    super.onClose();
  }
}
