import 'dart:async';
import 'dart:convert';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';

import '../i18n/l10n.dart';
import '../config/app_config_controller.dart';
import '../navigation/app_nav.dart';
import '../routes/app_routes.dart';
import '../network/api_client.dart';
import '../session/session_store.dart';
import '../state/job_offers.dart';
import '../state/rider_state.dart';
import '../../features/support/screens/support_screens.dart'
    show SupportSignals;
import 'background_push.dart';
import 'job_ringer.dart';
import 'notification_ids.dart';
import 'offer_alerts.dart';
import 'push_kinds.dart';
import 'rider_inbox.dart';

/// Background / closed-app pushes (own isolate): the ringing offer alert on
/// Android, stopping alerts for jobs that are gone, the rider's inbox.
@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) =>
    BackgroundPush.handle(message.data,
        title: message.notification?.title, body: message.notification?.body);

/// A push the rider tapped (or that arrived) before the app could act on it.
class PendingPush {
  const PendingPush(
      {required this.type,
      this.orderId,
      this.reason,
      this.action,
      this.ticketId,
      this.campaignId,
      this.expiresAt,
      this.jobKind,
      this.attempt,
      this.offerAction});

  /// The server's fan-out id for an offer (`attempt`).
  final String? attempt;

  /// An offer's expiry (`expires_at`): after it, nothing rings or opens.
  final DateTime? expiresAt;

  /// `order` | `parcel` (`job_kind`).
  final String? jobKind;

  /// The notification button the rider tapped (OfferAlerts.actionAccept /
  /// actionDecline); null for a plain tap.
  final String? offerAction;

  PendingPush withOfferAction(String? action) => PendingPush(
      type: type,
      orderId: orderId,
      reason: reason,
      action: this.action,
      ticketId: ticketId,
      campaignId: campaignId,
      expiresAt: expiresAt,
      jobKind: jobKind,
      attempt: attempt,
      offerAction: action);

  /// `rider_new_job`, `rider_job_cancelled`, `rider_status_changed`, …
  final String type;

  /// The job key: an order id, or a parcel as its negated id (`parcel_id`
  /// with `job_kind=parcel`; see RiderJob.id).
  final int? orderId;

  /// `support_ticket_*`: the ticket to open (target `ticket`).
  final int? ticketId;

  /// Notification campaign pushes (docs/NOTIFICATION_CAMPAIGNS.md): a tap is
  /// reported with [openedReport].
  final int? campaignId;

  /// Body for `POST /api/notifications/opened`; null unless a campaign push.
  Map<String, dynamic>? get openedReport =>
      campaignId == null ? null : {'campaign_id': campaignId};

  /// `data.reason` (e.g. `rider_profile_changed`: auto_offline,
  /// forced_offline, zone_changed; `rider_job_unassigned`: why).
  final String? reason;

  /// The generic target action (docs/NOTIFICATIONS.md): offer, job, chat,
  /// cash, earnings, documents, profile, account. Lets kinds this build
  /// doesn't know still open the right screen.
  final String? action;

  static PendingPush? fromData(Map<String, dynamic> data) {
    final type = data['type']?.toString();
    final parcelId = int.tryParse(data['parcel_id']?.toString() ?? '');
    final orderId = int.tryParse(data['order_id']?.toString() ?? '') ??
        (parcelId != null ? -parcelId : null);
    final action = targetAction(data);
    if (type == null && orderId == null && action == null) return null;
    final reason = data['reason']?.toString();
    final kind = data['job_kind']?.toString();
    final attempt = data['attempt']?.toString();
    return PendingPush(
        type: type ?? NotificationService.typeNewJob,
        orderId: orderId,
        reason: reason == null || reason.isEmpty ? null : reason,
        action: action,
        ticketId: int.tryParse(data['ticket_id']?.toString() ?? ''),
        campaignId: int.tryParse(data['campaign_id']?.toString() ?? ''),
        expiresAt: PushKinds.expiresAt(data),
        jobKind: kind == null || kind.isEmpty ? null : kind,
        attempt: attempt == null || attempt.isEmpty ? null : attempt);
  }

  /// `target` (JSON string or map) → action, else flat `target_action`.
  @visibleForTesting
  static String? targetAction(Map<String, dynamic> data) {
    var raw = data['target'];
    if (raw is String && raw.trim().isNotEmpty) {
      try {
        raw = jsonDecode(raw);
      } catch (_) {
        raw = null;
      }
    }
    final action =
        (raw is Map ? raw['action'] : data['target_action'])?.toString().trim();
    return action == null || action.isEmpty ? null : action;
  }

  /// Local-notification payloads: JSON now, a bare order id in older builds.
  static PendingPush? fromPayload(String? payload) {
    if (payload == null || payload.isEmpty) return null;
    try {
      final decoded = jsonDecode(payload);
      if (decoded is Map) return fromData(Map<String, dynamic>.from(decoded));
      if (decoded is int) {
        return PendingPush(
            type: NotificationService.typeNewJob, orderId: decoded);
      }
    } catch (_) {}
    final id = int.tryParse(payload);
    return id == null
        ? null
        : PendingPush(type: NotificationService.typeNewJob, orderId: id);
  }

  String toPayload() => jsonEncode({
        'type': type,
        if (orderId != null) 'order_id': '$orderId',
        if (reason != null) 'reason': reason,
        if (action != null) 'target_action': action,
        if (ticketId != null) 'ticket_id': '$ticketId',
        if (campaignId != null) 'campaign_id': '$campaignId',
        if (expiresAt != null)
          'expires_at': expiresAt!.toUtc().toIso8601String(),
        if (jobKind != null) 'job_kind': jobKind,
        if (attempt != null) 'attempt': attempt,
      });
}

/// Push for riders: new jobs in their zone, cancelled jobs, account status.
///
/// Foreground messages act straight away. A tap that arrives before the app
/// has routed (cold start, or while on sign-in/onboarding) is kept as
/// [pending] and handled when the main shell shows — AppNav calls
/// [consumePending] then; screens may call it too.
class NotificationService extends GetxService {
  final FlutterLocalNotificationsPlugin _local =
      FlutterLocalNotificationsPlugin();
  final FirebaseMessaging _messaging = FirebaseMessaging.instance;
  final ApiClient _api = ApiClient();

  static const typeNewJob = 'rider_new_job';
  static const typeJobCancelled = 'rider_job_cancelled';
  static const typeStatusChanged = 'rider_status_changed';

  /// Support took a job off this rider (unassigned or reassigned).
  static const typeJobUnassigned = 'rider_job_unassigned';

  /// Support gave this rider a job directly.
  static const typeJobAssigned = 'rider_job_assigned';

  /// Taken offline (auto / forced) or moved zone: reload profile + market.
  static const typeProfileChanged = 'rider_profile_changed';

  /// The customer wrote in a job's chat (target chat, ref = order id).
  static const typeChatMessage = 'chat_message';

  static const _jobsChannelId = 'rider_jobs';
  static const _updatesChannelId = 'rider_updates';

  /// Bundled sounds: `res/raw/new_order.mp3` on Android,
  /// `Runner/new_order.wav` on iOS (APNs `sound: new_order.wav`).
  static const _androidSound = RawResourceAndroidNotificationSound('new_order');
  static const _iosSound = 'new_order.wav';

  PendingPush? _pending;
  BackgroundPushRelay? _relay;

  static NotificationService? get maybe =>
      Get.isRegistered<NotificationService>()
          ? Get.find<NotificationService>()
          : null;

  /// The push waiting for the app to reach the main shell, if any.
  PendingPush? get pending => _pending;

  final Completer<void> _ready = Completer<void>();

  /// Completes once [init] has finished (or failed).
  Future<void> get ready => _ready.future;

  /// Runs un-awaited after runApp (AppBinding.startPush) so FCM / APNs never
  /// hold the first frame. The permission prompt comes from the main shell,
  /// behind an explainer (PushPermissionPrompt).
  Future<NotificationService> init() async {
    try {
      await _init();
    } finally {
      if (!_ready.isCompleted) _ready.complete();
    }
    // The shell may already be showing when a cold-start push is read.
    consumePending();
    return this;
  }

  /// Whether the OS hasn't been asked yet (iOS, Android 13+).
  Future<bool> get permissionUndecided async {
    try {
      final settings = await _messaging.getNotificationSettings();
      return settings.authorizationStatus == AuthorizationStatus.notDetermined;
    } catch (_) {
      return false;
    }
  }

  /// Shows the OS prompt; true when notifications are allowed.
  Future<bool> requestPermission() async {
    try {
      final settings = await _messaging.requestPermission(
          alert: true, badge: true, sound: true);
      return settings.authorizationStatus == AuthorizationStatus.authorized ||
          settings.authorizationStatus == AuthorizationStatus.provisional;
    } catch (_) {
      return false;
    }
  }

  Future<void> _init() async {
    await _local.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
        // Asked later, with context, not at launch.
        iOS: DarwinInitializationSettings(
          requestAlertPermission: false,
          requestBadgePermission: false,
          requestSoundPermission: false,
        ),
      ),
      onDidReceiveNotificationResponse: (response) => _onTap(
          PendingPush.fromPayload(response.payload)
              ?.withOfferAction(response.actionId)),
    );

    // A ring an earlier (killed) process left behind stops now.
    await JobRinger.instance.cancelStale();

    await refreshChannels();

    // Pushes the background isolate handled while this one was alive.
    _relay = BackgroundPushRelay(_onRelayed)..start();

    FirebaseMessaging.onMessage.listen(_onForeground);
    FirebaseMessaging.onMessageOpenedApp
        .listen((message) => _onTap(PendingPush.fromData(message.data)));

    // Cold start from a tapped push / local notification: keep it until the
    // app has routed to the main shell.
    try {
      final initial = await _messaging.getInitialMessage();
      if (initial != null) _pending = PendingPush.fromData(initial.data);
    } catch (_) {}
    try {
      final launch = await _local.getNotificationAppLaunchDetails();
      if (launch?.didNotificationLaunchApp ?? false) {
        final response = launch!.notificationResponse;
        _pending ??= PendingPush.fromPayload(response?.payload)
            ?.withOfferAction(response?.actionId);
      }
    } catch (_) {}
    // Opened from the launcher while an offer was ringing in the background.
    await takeBackgroundOffer();

    AppNav.addMainShownListener(consumePending);
    try {
      AppLifecycleListener(onResume: _onAppResumed);
    } catch (_) {}

    _messaging.onTokenRefresh.listen((token) {
      if (Get.find<SessionStore>().accessToken != null) _register(token);
    });
  }

  /// (Re)creates the Android channels with names in the current language.
  /// Android keeps a channel's sound but updates its name/description, so
  /// this is safe to call after every language change.
  Future<void> refreshChannels([Locale? locale]) async {
    final strings = locale == null ? l10n : l10nFor(locale);
    final android = _local.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    if (android == null) return;
    try {
      await android.createNotificationChannel(AndroidNotificationChannel(
        _jobsChannelId,
        strings.notifChannelJobs,
        description: strings.notifChannelJobsDesc,
        importance: Importance.max,
        playSound: true,
        sound: _androidSound,
      ));
      await android.createNotificationChannel(AndroidNotificationChannel(
        _updatesChannelId,
        strings.notifChannelUpdates,
        description: strings.notifChannelUpdatesDesc,
        importance: Importance.high,
      ));
    } catch (error) {
      debugPrint('notification channels: $error');
    }
  }

  /// Handles the pending push, if any, and clears it. Returns whether there
  /// was one. Only acts once the rider is on the main shell.
  bool consumePending() {
    final push = _pending;
    if (push == null || !_canAct) return false;
    _pending = null;
    _reportOpened(push);
    _dispatch(push, tapped: true);
    return true;
  }

  /// Forgets a pending push (sign-out).
  void clearPending() => _pending = null;

  @override
  void onClose() {
    _relay?.stop();
    super.onClose();
  }

  /// An offer that rang in the background (OfferAlerts) while the rider
  /// opened the app some other way: its alert stops and, while still live,
  /// it opens as a ringing request once the main shell shows.
  Future<void> takeBackgroundOffer() async {
    final stored = await OfferAlerts.take();
    await OfferAlerts.instance.cancelAll();
    if (stored == null || !stored.isLive(DateTime.now())) return;
    final push = PendingPush.fromData(stored.data);
    if (push == null || push.orderId == null) return;
    // A tap on the alert itself is already pending (or being handled).
    if (_pending != null || _recentlyOpened(push.orderId!)) return;
    if (_canAct) {
      _dispatch(push, tapped: true);
    } else {
      _pending = push;
    }
  }

  Future<void> _onAppResumed() async {
    unawaited(RiderInbox.maybe?.load());
    unawaited(RiderInbox.maybe?.refreshSupportUnread());
    await takeBackgroundOffer();
  }

  /// A push the background isolate handled while this isolate was alive
  /// (app in the background): bring the state up to date without tray
  /// notices — the background isolate already showed what was needed.
  void _onRelayed(Map<String, String> data) {
    final push = PendingPush.fromData(data);
    final type = push?.type;
    final state = _state;
    if (push == null || state == null || !_signedIn) return;
    final id = push.orderId;
    if (PushKinds.isOffer(type)) {
      if (id != null) {
        state.offers.receive(id,
            expiresAt: push.expiresAt,
            kind: push.jobKind,
            attempt: push.attempt);
      }
      state.onPoolChanged();
    } else if (PushKinds.isTaken(type, data)) {
      if (id != null) {
        state.onJobTaken(id, cancelled: push.reason == 'cancelled');
      }
    } else if (PushKinds.isOfferExpired(type)) {
      if (id != null) state.onOfferExpired(id);
    } else if (type == PushKinds.chatMessage) {
      state.onChatMessage(id);
    } else {
      switch (type) {
        case typeJobCancelled:
          if (id != null) unawaited(state.onJobCancelled(id));
        case typeJobUnassigned:
          if (id != null) unawaited(state.onJobUnassigned(id));
        case typeJobAssigned:
          if (id != null) unawaited(state.onJobAssigned(id));
        case typeProfileChanged || typeStatusChanged:
          unawaited(state.loadProfile().then((_) {}, onError: (Object _) {}));
        default:
          _refreshFor(type, data);
      }
    }
    unawaited(RiderInbox.maybe?.load());
  }

  /// Money, documents and support pushes: refresh what they change (the
  /// cash cap check reads the cash held).
  void _refreshFor(String? type, Map<String, dynamic> data) {
    final state = _state;
    if (state == null) return;
    if (type == PushKinds.cashSettled || PushKinds.isPayout(type)) {
      unawaited(state.refreshEarnings());
    } else if (PushKinds.isDocument(type)) {
      unawaited(state.loadProfile().then((_) {}, onError: (Object _) {}));
    } else if (PushKinds.isTicket(type)) {
      final ticket = int.tryParse(data['ticket_id']?.toString() ?? '');
      SupportSignals.ticketChanged(ticket);
      unawaited(RiderInbox.maybe?.refreshSupportUnread());
    } else if (PushKinds.isRetryDelivery(type)) {
      unawaited(state.refreshJobs());
    }
  }

  Future<void> registerCurrentToken() async {
    try {
      final token = await _messaging.getToken();
      if (token != null) await _register(token);
    } catch (_) {}
  }

  /// Unlinks this device on the server (needs the session token).
  Future<void> clearToken() async {
    try {
      String? token;
      try {
        token = await _messaging.getToken().timeout(const Duration(seconds: 6));
      } catch (_) {}
      // Only this device; the rider's other devices keep getting jobs.
      await _api.delete('/api/devices/fcm-token',
          body: {if (token != null) 'fcm_token': token});
    } catch (_) {}
  }

  /// Deletes this install's FCM token locally, so even if the server call
  /// failed the old token stops receiving the previous rider's pushes.
  Future<void> deleteLocalToken() async {
    try {
      await _messaging.deleteToken().timeout(const Duration(seconds: 6));
    } catch (_) {}
  }

  Future<void> _register(String token) async {
    try {
      await _api.post('/api/devices/fcm-token',
          body: deviceRegistrationBody(token, locale: _localeCode()));
    } catch (_) {}
  }

  /// What this device tells the server: token, app, platform and language
  /// (pushes are written in it; docs/NOTIFICATIONS.md).
  @visibleForTesting
  static Map<String, dynamic> deviceRegistrationBody(String token,
          {String? locale, TargetPlatform? platform}) =>
      {
        'fcm_token': token,
        'app': 'rider',
        'platform': switch (platform ?? defaultTargetPlatform) {
          TargetPlatform.iOS || TargetPlatform.macOS => 'ios',
          _ => 'android',
        },
        if (locale != null && locale.isNotEmpty) 'locale': locale,
      };

  String? _localeCode() => Get.locale?.languageCode;

  bool get _signedIn =>
      Get.isRegistered<SessionStore>() &&
      Get.find<SessionStore>().accessToken != null;

  bool get _canAct =>
      _signedIn && Get.isRegistered<RiderState>() && AppNav.isOnMain;

  RiderState? get _state =>
      Get.isRegistered<RiderState>() ? Get.find<RiderState>() : null;

  void _onTap(PendingPush? push) {
    if (push == null) return;
    if (push.type == typeStatusChanged) {
      // Splash re-reads the profile anyway; only act once routed.
      if (_signedIn && AppNav.topRoute != null) _onStatusChanged();
      return;
    }
    if (_canAct) {
      _reportOpened(push);
      _dispatch(push, tapped: true);
    } else {
      _pending = push;
    }
  }

  /// Campaign pushes: tell the server it was opened (fire-and-forget,
  /// idempotent server-side).
  void _reportOpened(PendingPush push) {
    final body = push.openedReport;
    if (body == null || !_signedIn) return;
    _api
        .post('/api/notifications/opened', body: body)
        .then((_) {}, onError: (Object _) {});
  }

  void _dispatch(PendingPush push, {required bool tapped}) {
    switch (push.type) {
      case typeJobCancelled:
        _onJobCancelled(push.orderId);
      case typeStatusChanged:
        _onStatusChanged();
      // Never routed to openRequest: the job was taken away.
      case typeJobUnassigned:
        _onJobUnassigned(push.orderId);
      case typeJobAssigned:
        _onJobAssigned(push.orderId, open: true);
      case typeProfileChanged:
        _onProfileChanged(push.reason);
      default:
        if (PushKinds.isTaken(push.type, {'reason': push.reason}) &&
            push.orderId != null) {
          _state?.onJobTaken(push.orderId!,
              cancelled: push.reason == 'cancelled');
          return;
        }
        if (PushKinds.isRetryDelivery(push.type)) {
          unawaited(_state?.onRetryDelivery(push.orderId));
          return;
        }
        if (tapped) _openTarget(push);
    }
  }

  /// Taps on everything else, by generic target: a chat opens that job's
  /// chat, cash/payout/document notices their screens, and only a job offer
  /// (or an old push with just an order id) opens the request screen.
  void _openTarget(PendingPush push) {
    final state = _state;
    final id = push.orderId;
    switch (push.action) {
      case 'chat':
        _openChat(id);
      case 'cash':
        AppNav.toCashLedger();
      case 'earnings':
        AppNav.toRiderPayouts();
      case 'documents':
        AppNav.toDocuments();
      case 'profile':
        _onProfileChanged(push.reason);
      case 'account':
        _onStatusChanged();
      case 'ticket':
        final ticket = push.ticketId;
        if (ticket != null && SupportSignals.openTicketId == ticket) {
          // Already reading it: just show the new reply.
          SupportSignals.ticketChanged(ticket);
        } else if (ticket != null) {
          AppNav.toSupportTicket(ticket);
        } else {
          AppNav.toSupportTickets();
        }
      case 'job':
        final job = id == null
            ? null
            : state?.active.firstWhereOrNull((j) => j.id == id);
        if (job != null) state?.openJob(job);
      case 'offer' || null:
        if (id != null) unawaited(_openOffer(push));
    }
  }

  /// A tapped offer (notification, its Accept / Decline, or the full-screen
  /// alert): the request screen, ringing again unless the rider already
  /// chose — unless the offer has expired or been taken meanwhile.
  int? _openedOffer;
  DateTime? _openedOfferAt;

  /// The full-screen alert, its tap and the "app resumed" check can all
  /// report the same offer within a moment: open it once.
  bool _recentlyOpened(int jobId) {
    final at = _openedOfferAt;
    return _openedOffer == jobId &&
        at != null &&
        DateTime.now().difference(at) < const Duration(seconds: 45);
  }

  Future<void> _openOffer(PendingPush push) async {
    final state = _state;
    final id = push.orderId;
    if (state == null || id == null) return;
    if (_recentlyOpened(id) &&
        push.offerAction == null &&
        AppNav.topRoute == AppRoutes.incomingRequest &&
        state.focused.value?.id == id) {
      return;
    }
    _openedOffer = id;
    _openedOfferAt = DateTime.now();
    unawaited(OfferAlerts.instance.cancel(id));
    unawaited(OfferAlerts.forget(id));
    final offer = state.offers.receive(id,
        expiresAt: push.expiresAt, kind: push.jobKind, attempt: push.attempt);
    if (!offer.isLive && offer.state != OfferState.accepted) {
      RiderState.toast(state.offerGoneMessage(id));
      return;
    }
    final intent = switch (push.offerAction) {
      OfferAlerts.actionAccept => RequestIntent.accept,
      OfferAlerts.actionDecline => RequestIntent.decline,
      _ => null,
    };
    // A plain tap on a still-ringing alert rings on in the app.
    await state.openRequest(id,
        ring: intent == null && push.expiresAt != null, intent: intent);
  }

  /// The chat of a job the rider still holds (the chat screen reads the
  /// focused job).
  Future<void> _openChat(int? orderId) async {
    final state = _state;
    if (state == null || orderId == null) return;
    var job = state.active.firstWhereOrNull((j) => j.id == orderId);
    if (job == null) {
      await state.refreshJobs();
      job = state.active.firstWhereOrNull((j) => j.id == orderId);
    }
    if (job == null) return;
    if (AppNav.topRoute == AppRoutes.riderChat &&
        state.focused.value?.id == orderId) {
      return;
    }
    state.focused.value = job;
    await AppNav.toRiderChat();
  }

  /// Already reading that job's chat: the chat screen shows the message.
  bool _isChatOpenFor(int? orderId) =>
      orderId != null &&
      AppNav.topRoute == AppRoutes.riderChat &&
      _state?.focused.value?.id == orderId;

  Future<void> _onForeground(RemoteMessage message) async {
    final push = PendingPush.fromData(message.data);
    final notification = message.notification;
    final type = push?.type;
    final id = push?.orderId;
    switch (type) {
      case typeNewJob:
        final state = _state;
        if (state == null || !_canAct) {
          await _show(message, push!, jobs: true);
          break;
        }
        // Offline riders aren't offered jobs; don't ring for one. Otherwise
        // the request opens full screen and rings until answered; when it
        // can't (mid-proof, at the job limit…) a tray notification instead.
        // An offer already taken or expired shows nothing.
        if (state.isOnline &&
            !await state.onNewJobPush(id,
                expiresAt: push!.expiresAt,
                kind: push.jobKind,
                attempt: push.attempt)) {
          await _show(message, push, jobs: true);
        }
      case typeJobCancelled:
        if (id != null) unawaited(OfferAlerts.instance.cancel(id));
        _onJobCancelled(id);
      case typeStatusChanged:
        unawaited(RiderInbox.maybe?.record(message.data,
            title: notification?.title, body: notification?.body));
        _onStatusChanged();
      case typeJobUnassigned:
        _onJobUnassigned(id);
      case typeJobAssigned:
        _onJobAssigned(id, open: false);
      case typeProfileChanged:
        unawaited(RiderInbox.maybe?.record(message.data,
            title: notification?.title, body: notification?.body));
        _onProfileChanged(push!.reason);
      default:
        if (push == null) break;
        // Another rider took an offer: it goes quietly (a request screen
        // showing it closes with "taken").
        if (PushKinds.isTaken(type, message.data)) {
          if (id != null) {
            _state?.onJobTaken(id, cancelled: push.reason == 'cancelled');
          }
          break;
        }
        if (PushKinds.isOfferExpired(type)) {
          if (id != null) _state?.onOfferExpired(id);
          break;
        }
        if (PushKinds.isRetryDelivery(type)) {
          unawaited(_state?.onRetryDelivery(id));
          if (notification != null) await _show(message, push, jobs: false);
          break;
        }
        if (type == typeChatMessage) {
          // The delivery screen's chat badge updates at once.
          _state?.onChatMessage(id);
          if (_isChatOpenFor(id)) break;
        }
        _refreshFor(type, message.data);
        unawaited(RiderInbox.maybe?.record(message.data,
            title: notification?.title, body: notification?.body));
        // Reading that ticket right now: it refreshes in place.
        if (PushKinds.isTicket(type) &&
            push.ticketId != null &&
            SupportSignals.openTicketId == push.ticketId) {
          break;
        }
        if (notification != null) {
          await _show(message, push, jobs: false);
        }
    }
  }

  /// A tray notice for a foreground push, in its own id range per kind
  /// (NotificationIds) so it can never replace the job ring.
  @visibleForTesting
  static int trayId(PendingPush push, {int seed = 0}) {
    if (push.type == typeChatMessage && push.orderId != null) {
      return NotificationIds.chat(push.orderId!);
    }
    if (push.ticketId != null) return NotificationIds.ticket(push.ticketId!);
    if (push.orderId != null) return NotificationIds.job(push.orderId!);
    return NotificationIds.other(seed);
  }

  Future<void> _show(RemoteMessage message, PendingPush push,
      {required bool jobs}) async {
    final notification = message.notification;
    if (notification == null) return;
    final strings = l10n;
    await _local.show(
      id: trayId(push, seed: message.messageId?.hashCode ?? message.hashCode),
      title: notification.title,
      body: notification.body,
      notificationDetails: NotificationDetails(
        android: jobs
            ? AndroidNotificationDetails(
                _jobsChannelId,
                strings.notifChannelJobs,
                channelDescription: strings.notifChannelJobsDesc,
                importance: Importance.max,
                priority: Priority.high,
                sound: _androidSound,
                timeoutAfter: _jobNoticeTimeout(push),
              )
            : AndroidNotificationDetails(
                _updatesChannelId,
                strings.notifChannelUpdates,
                channelDescription: strings.notifChannelUpdatesDesc,
                importance: Importance.high,
                priority: Priority.high,
              ),
        iOS: DarwinNotificationDetails(
          presentSound: true,
          sound: jobs ? _iosSound : null,
          interruptionLevel: jobs
              ? InterruptionLevel.timeSensitive
              : InterruptionLevel.active,
        ),
      ),
      payload: push.toPayload(),
    );
  }

  /// A new-job tray notice goes when its offer expires.
  int? _jobNoticeTimeout(PendingPush push) {
    final expires = push.expiresAt;
    if (expires == null || push.type != typeNewJob) return null;
    final left = expires.difference(DateTime.now()).inMilliseconds;
    return left > 0 ? left : 1;
  }

  /// Drops the job everywhere (RiderState marks a focused one cancelled so
  /// the flow screen can exit) and tells the rider.
  Future<void> _onJobCancelled(int? orderId) async {
    final state = _state;
    if (state == null || !_signedIn) return;
    if (orderId == null) {
      unawaited(state.refreshJobs());
      RiderState.toast(l10n.notifJobCancelled);
      return;
    }
    // Quiet when this device closed it itself (returned to the store).
    if (await state.onJobCancelled(orderId)) {
      RiderState.toast(l10n.notifJobCancelled);
    }
  }

  /// Support took the job away: drop it everywhere (a flow screen showing
  /// it switches to "taken off your list") and say so.
  Future<void> _onJobUnassigned(int? orderId) async {
    final state = _state;
    if (state == null || !_signedIn) return;
    if (orderId == null) {
      unawaited(state.refreshJobs());
      return;
    }
    final number = (state.active.firstWhereOrNull((j) => j.id == orderId) ??
            state.available.firstWhereOrNull((j) => j.id == orderId) ??
            (state.focused.value?.id == orderId ? state.focused.value : null))
        ?.number;
    await state.onJobUnassigned(orderId);
    RiderState.toast(number != null
        ? l10n.jobRemovedToast(number)
        : l10n.jobNoLongerAvailable);
  }

  /// Support assigned this rider a job: it's in the active list; a tap (or
  /// the rider sitting on the home screen) opens it.
  Future<void> _onJobAssigned(int? orderId, {required bool open}) async {
    final state = _state;
    if (state == null || !_signedIn || orderId == null) return;
    final job = await state.onJobAssigned(orderId);
    if (job == null) return;
    if (open || AppNav.topRoute == AppRoutes.main) {
      state.openJob(job);
    }
    RiderState.toast(l10n.jobAssignedToast(job.number));
  }

  /// Offline by the system or support, or a new zone/market: reload the
  /// profile (which raises the offline banner) and the market settings.
  Future<void> _onProfileChanged(String? reason) async {
    final state = _state;
    if (state == null || !_signedIn) return;
    try {
      await state.loadProfile();
      await state.refreshJobs();
    } catch (_) {}
    switch (reason) {
      case 'zone_changed':
        unawaited(_reloadBootstrap());
        RiderState.toast(l10n.zoneChangedToast);
      case 'zone_change_rejected':
        RiderState.toast(l10n.zoneChangeRejectedToast);
      case 'auto_offline' || 'forced_offline' || 'inactive' || 'forced':
        // RiderState.loadProfile shows the offline banner/toast.
        break;
      default:
        RiderState.toast(l10n.profileChangedToast);
    }
  }

  /// Currency / number format follow the rider's market.
  Future<void> _reloadBootstrap() async {
    try {
      if (Get.isRegistered<AppConfigController>()) {
        await Get.find<AppConfigController>().refresh();
      }
    } catch (_) {}
  }

  bool _statusBusy = false;

  /// Approval / rejection / suspension: reload the profile and send the
  /// rider where their account now is. A rider already on the main shell
  /// (maybe mid-delivery) stays put; the dashboard reflects the new status.
  Future<void> _onStatusChanged() async {
    final state = _state;
    if (state == null || !_signedIn || _statusBusy) return;
    _statusBusy = true;
    try {
      final profile = await state.loadProfile();
      final staysOnMain =
          (profile.isApproved || profile.isSuspended) && AppNav.isOnMain;
      if (staysOnMain) {
        await state.refreshJobs();
        RiderState.toast(l10n.notifStatusChanged);
      } else {
        await AppNav.routeForProfile(profile);
      }
    } catch (error) {
      debugPrint('status refresh failed: $error');
    } finally {
      _statusBusy = false;
    }
  }
}
