import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:rapidmart_realtime/rapidmart_realtime.dart'
    show AdaptivePoller, RealtimeChannels, RealtimeEvent, RealtimeEvents;

import '../../../core/i18n/l10n.dart';
import '../../../core/models/rider_chat.dart';
import '../../../core/models/rider_job.dart';
import '../../../core/realtime/rider_realtime_service.dart';
import '../../../core/state/rider_state.dart';

class ChatBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(ChatController());
  }
}

/// Chat with the customer about the focused job. New messages arrive over
/// realtime (`chat.message` on the order's chat channel); polls every few
/// seconds while the socket is down, every [livePollInterval] while it is up.
class ChatController extends GetxController {
  static const pollInterval = Duration(seconds: 5);
  static const livePollInterval = Duration(seconds: 30);

  final messages = <RiderChatMessage>[].obs;
  final loading = true.obs;
  final failed = false.obs;
  final sending = false.obs;
  final counterpart = RxnString();
  final input = TextEditingController();
  final scroll = ScrollController();

  late final RiderJob? job;
  int? _conversationId;
  AdaptivePoller? _poll;
  StreamSubscription<RealtimeEvent>? _events;
  bool _polling = false;

  RiderRealtimeService? get _realtime => Get.isRegistered<RiderRealtimeService>()
      ? Get.find<RiderRealtimeService>()
      : null;

  RiderState get state => Get.find<RiderState>();

  @override
  void onInit() {
    super.onInit();
    job = state.focused.value;
    open();
  }

  Future<void> open() async {
    final current = job;
    if (current == null) return;
    loading.value = true;
    failed.value = false;
    try {
      final chat = await state.repository.chatForOrder(current.id);
      _conversationId = chat.id;
      counterpart.value = chat.counterpartName;
      messages.assignAll(chat.messages);
      _scrollToEnd();
      _poll?.stop();
      _poll = AdaptivePoller(
        client: _realtime?.client,
        interval: pollInterval,
        liveInterval: livePollInterval,
        onPoll: _fetchNew,
      )..start();
      if (!current.isParcel) {
        unawaited(_events?.cancel());
        _events = _realtime?.client
            .subscribe(RealtimeChannels.chat(current.serverId))
            .listen((event) {
          if (event.name == RealtimeEvents.chatMessage) unawaited(_fetchNew());
        });
      }
    } catch (_) {
      failed.value = true;
    } finally {
      loading.value = false;
    }
  }

  Future<void> _fetchNew() async {
    final id = _conversationId;
    if (id == null || _polling) return;
    _polling = true;
    try {
      final lastId = messages.where((m) => !m.pending).lastOrNull?.id;
      final chat = await state.repository.chat(id, afterId: lastId);
      final known = messages.map((m) => m.id).toSet();
      final fresh = chat.messages.where((m) => !known.contains(m.id)).toList();
      if (fresh.isNotEmpty) {
        messages.addAll(fresh);
        _scrollToEnd();
      }
    } catch (_) {
      // Missed one; the next poll is seconds away.
    } finally {
      _polling = false;
    }
  }

  Future<void> send() async {
    final id = _conversationId;
    final body = input.text.trim();
    if (id == null || body.isEmpty || sending.value) return;
    sending.value = true;
    final temp = RiderChatMessage(
        id: -DateTime.now().millisecondsSinceEpoch,
        body: body,
        mine: true,
        createdAt: DateTime.now(),
        pending: true);
    messages.add(temp);
    input.clear();
    _scrollToEnd();
    try {
      final sent = await state.repository.sendChat(id, body);
      final index = messages.indexWhere((m) => m.id == temp.id);
      if (messages.any((m) => m.id == sent.id)) {
        messages.removeWhere((m) => m.id == temp.id);
      } else if (index >= 0) {
        messages[index] = sent;
      }
    } catch (error) {
      messages.removeWhere((m) => m.id == temp.id);
      if (input.text.isEmpty) input.text = body;
      RiderState.toast(l10n.chatSendFailed);
    } finally {
      sending.value = false;
    }
  }

  void _scrollToEnd() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (scroll.hasClients) {
        scroll.animateTo(scroll.position.maxScrollExtent,
            duration: const Duration(milliseconds: 200), curve: Curves.easeOut);
      }
    });
  }

  @override
  void onClose() {
    _poll?.stop();
    unawaited(_events?.cancel());
    input.dispose();
    scroll.dispose();
    super.onClose();
  }
}
