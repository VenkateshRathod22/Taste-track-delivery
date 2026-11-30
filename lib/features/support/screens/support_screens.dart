import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/widgets/load_error.dart';
import '../../../core/navigation/app_nav.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/notifications/rider_inbox.dart';
import '../../../core/state/rider_state.dart';
import '../../../core/theme/rider_colors.dart';
import '../../../core/widgets/rider_ui.dart';
import '../../flow/widgets/job_format.dart';
import '../../flow/widgets/state_cards.dart';
import '../data/support_repository.dart';
import '../models/support_ticket.dart';

/// Support pushes → open ticket screens, without a polling round trip.
abstract final class SupportSignals {
  /// The ticket whose conversation is on screen, if any (a reply push for
  /// it refreshes it in place instead of a tray notice).
  static int? openTicketId;

  /// Bumped with the ticket id a support push was about (null: unknown).
  static final changed = ValueNotifier<(int?, int)>((null, 0));

  static void ticketChanged(int? ticketId) =>
      changed.value = (ticketId, changed.value.$2 + 1);
}

/// Rider help: their support tickets (docs/DISPATCH_PARCELS_SUPPORT.md).
class SupportTicketsScreen extends StatefulWidget {
  const SupportTicketsScreen({super.key, this.repository});

  final SupportRepository? repository;

  @override
  State<SupportTicketsScreen> createState() => _SupportTicketsScreenState();
}

class _SupportTicketsScreenState extends State<SupportTicketsScreen> {
  late final SupportRepository _repo = widget.repository ?? SupportRepository();
  final _tickets = <SupportTicket>[];
  int _page = 1;
  bool _hasMore = false;
  bool _loading = false;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    _load(reset: true);
    SupportSignals.changed.addListener(_onSignal);
    unawaited(RiderInbox.maybe?.markAreaRead(InboxArea.support));
  }

  @override
  void dispose() {
    SupportSignals.changed.removeListener(_onSignal);
    unawaited(RiderInbox.maybe?.refreshSupportUnread());
    super.dispose();
  }

  void _onSignal() {
    if (mounted) _load(reset: true);
  }

  Future<void> _load({bool reset = false}) async {
    if (_loading) return;
    setState(() => _loading = true);
    try {
      final result = await _repo.tickets(page: reset ? 1 : _page + 1);
      if (!mounted) return;
      setState(() {
        if (reset) _tickets.clear();
        _tickets.addAll(result.tickets);
        _page = result.page;
        _hasMore = result.hasMore;
        _failed = false;
      });
    } catch (_) {
      if (mounted) setState(() => _failed = true);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _new() async {
    final created =
        await Get.to<SupportTicket>(() => NewTicketScreen(repository: _repo));
    if (!mounted) return;
    await _load(reset: true);
    if (created != null) await _open(created.id);
  }

  Future<void> _open(int id) async {
    await Get.to(() => TicketDetailScreen(ticketId: id, repository: _repo));
    if (mounted) _load(reset: true);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: RiderColors.overlay,
      child: Scaffold(
        backgroundColor: RiderColors.page,
        body: Column(
          children: [
            RiderPageHeader(
              leading: const BackBtn(),
              title: l10n.supportTicketsTitle,
              trailing: Semantics(
                button: true,
                label: l10n.supportNewTicket,
                child: RiderIconBtn(icon: PhosphorIconsBold.plus, onTap: _new),
              ),
            ),
            Expanded(
              child: RefreshIndicator(
                onRefresh: () => _load(reset: true),
                color: RiderColors.primary,
                child: _tickets.isEmpty
                    ? ListView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: const EdgeInsets.only(top: 24),
                        children: [
                          if (_failed)
                            LoadErrorPage(onRetry: () => _load(reset: true))
                          else if (_loading)
                            Padding(
                              padding: const EdgeInsets.all(40),
                              child: Center(
                                  child: CircularProgressIndicator(
                                      color: RiderColors.primary)),
                            )
                          else ...[
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 20),
                              child: EmptyStateCard(
                                  icon: PhosphorIconsRegular.lifebuoy,
                                  text: l10n.supportTicketsEmptyBody),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(20),
                              child: RiderPrimaryBtn(
                                  label: l10n.supportNewTicket,
                                  icon: PhosphorIconsBold.plus,
                                  onPressed: _new),
                            ),
                          ],
                        ],
                      )
                    : ListView.builder(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: const EdgeInsets.only(top: 14, bottom: 16),
                        itemCount: _tickets.length + (_hasMore ? 1 : 0),
                        itemBuilder: (_, i) {
                          if (i == _tickets.length) {
                            return Padding(
                              padding: const EdgeInsets.all(14),
                              child: Center(
                                child: RiderPrimaryBtn(
                                    label: l10n.jobShowMore,
                                    icon: PhosphorIconsBold.caretDown,
                                    ghost: true,
                                    small: true,
                                    expand: false,
                                    loading: _loading,
                                    onPressed: () => _load()),
                              ),
                            );
                          }
                          final ticket = _tickets[i];
                          return RiderCard(
                            padding: const EdgeInsets.all(14),
                            onTap: () => _open(ticket.id),
                            child: Row(
                              children: [
                                if (ticket.unread) ...[
                                  Container(
                                      width: 8,
                                      height: 8,
                                      decoration: BoxDecoration(
                                          color: RiderColors.danger,
                                          shape: BoxShape.circle)),
                                  const SizedBox(width: 8),
                                ],
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(ticket.subject,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: rText(
                                              size: 14.5,
                                              weight: ticket.unread
                                                  ? FontWeight.w800
                                                  : FontWeight.w700)),
                                      const SizedBox(height: 2),
                                      Text(
                                          [
                                            JobFormat.ltr(ticket.number),
                                            if (ticket.context.isNotEmpty)
                                              ticket.context,
                                          ].join(' · '),
                                          style: rText(
                                              size: 12,
                                              weight: FontWeight.w500,
                                              color: RiderColors.muted)),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 8),
                                _StatusBadge(ticket: ticket),
                              ],
                            ),
                          );
                        },
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  const _StatusBadge({required this.ticket});

  final SupportTicket ticket;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final (label, variant) = switch (ticket.status) {
      SupportTicketStatus.open => (
          l10n.supportStatusOpen,
          RiderBadgeVariant.warning
        ),
      SupportTicketStatus.pending => (
          l10n.supportStatusPending,
          RiderBadgeVariant.primary
        ),
      SupportTicketStatus.resolved => (
          l10n.supportStatusResolved,
          RiderBadgeVariant.success
        ),
      SupportTicketStatus.closed => (
          l10n.supportStatusClosed,
          RiderBadgeVariant.neutral
        ),
    };
    return RiderBadge(label: ticket.statusLabel ?? label, variant: variant);
  }
}

/// New ticket: category, message, up to [maxPhotos] photos; optionally about
/// one of the rider's jobs ([orderId] / [parcelId]).
class NewTicketScreen extends StatefulWidget {
  const NewTicketScreen(
      {super.key,
      this.repository,
      this.orderId,
      this.parcelId,
      this.jobNumber});

  final SupportRepository? repository;
  final int? orderId;
  final int? parcelId;
  final String? jobNumber;

  static const maxPhotos = 4;

  @override
  State<NewTicketScreen> createState() => _NewTicketScreenState();
}

class _NewTicketScreenState extends State<NewTicketScreen> {
  late final SupportRepository _repo = widget.repository ?? SupportRepository();
  final _message = TextEditingController();
  final _photos = <File>[];
  List<SupportCategory> _categories = const [];
  String? _category;
  bool _loadingCategories = true;
  bool _sending = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadCategories();
  }

  @override
  void dispose() {
    _message.dispose();
    super.dispose();
  }

  Future<void> _loadCategories() async {
    setState(() => _loadingCategories = true);
    try {
      final categories = await _repo.categories();
      if (!mounted) return;
      setState(() {
        _categories = categories;
        final wanted = widget.orderId != null || widget.parcelId != null
            ? 'delivery'
            : null;
        _category = categories.any((c) => c.key == wanted) ? wanted : null;
        _error = null;
      });
    } catch (_) {
      if (mounted) setState(() => _error = context.l10n.supportLoadFailed);
    } finally {
      if (mounted) setState(() => _loadingCategories = false);
    }
  }

  Future<void> _addPhoto() async {
    final picked = await ImagePicker().pickImage(
        source: ImageSource.gallery, maxWidth: 1600, imageQuality: 80);
    if (picked != null && mounted) {
      setState(() => _photos.add(File(picked.path)));
    }
  }

  Future<void> _send() async {
    final l10n = context.l10n;
    final text = _message.text.trim();
    if (_category == null) {
      setState(() => _error = l10n.supportChooseCategory);
      return;
    }
    if (text.length < 3) {
      setState(() => _error = l10n.supportMessageTooShort);
      return;
    }
    setState(() {
      _sending = true;
      _error = null;
    });
    try {
      final paths = <String>[];
      for (final photo in _photos) {
        paths.add(await _repo.uploadPhoto(photo));
      }
      final ticket = await _repo.open(
          category: _category!,
          message: text,
          orderId: widget.orderId,
          parcelId: widget.parcelId,
          attachments: paths);
      // The navigator itself: Get.back() would only close a visible toast.
      if (mounted) AppNav.pop(ticket);
    } on ApiException catch (e) {
      final field = e.fieldErrors?.values.firstOrNull?.firstOrNull;
      if (mounted) setState(() => _error = field ?? e.message);
    } catch (_) {
      if (mounted) setState(() => _error = l10n.supportSendFailed);
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: RiderColors.overlay,
      child: Scaffold(
        backgroundColor: RiderColors.page,
        body: Column(
          children: [
            RiderPageHeader(
                leading: const BackBtn(), title: l10n.supportNewTitle),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  if (widget.jobNumber != null) ...[
                    Text(l10n.supportAboutJob(widget.jobNumber!),
                        style: rText(size: 14, weight: FontWeight.w700)),
                    const SizedBox(height: 14),
                  ],
                  Text(l10n.supportWhatAbout,
                      style: rText(size: 15, weight: FontWeight.w800)),
                  const SizedBox(height: 10),
                  if (_loadingCategories)
                    Center(
                        child: CircularProgressIndicator(
                            color: RiderColors.primary))
                  else
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        for (final category in _categories)
                          ChoiceChip(
                            label: Text(category.label),
                            selected: _category == category.key,
                            onSelected: (_) =>
                                setState(() => _category = category.key),
                          ),
                      ],
                    ),
                  const SizedBox(height: 18),
                  Text(l10n.supportMessageLabel,
                      style: rText(size: 15, weight: FontWeight.w800)),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _message,
                    minLines: 5,
                    maxLines: 10,
                    maxLength: 4000,
                    textCapitalization: TextCapitalization.sentences,
                    decoration: InputDecoration(
                      hintText: l10n.supportMessageHint,
                      filled: true,
                      fillColor: RiderColors.surface,
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14)),
                    ),
                  ),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (var i = 0; i < _photos.length; i++)
                        GestureDetector(
                          onTap: () => setState(() => _photos.removeAt(i)),
                          child: Semantics(
                            button: true,
                            label: l10n.supportRemovePhoto,
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.file(_photos[i],
                                  width: 72, height: 72, fit: BoxFit.cover),
                            ),
                          ),
                        ),
                      if (_photos.length < NewTicketScreen.maxPhotos)
                        RiderPrimaryBtn(
                            label: l10n.supportAddPhoto,
                            icon: PhosphorIconsRegular.camera,
                            ghost: true,
                            small: true,
                            expand: false,
                            onPressed: _sending ? null : _addPhoto),
                    ],
                  ),
                  if (_error != null) ...[
                    const SizedBox(height: 12),
                    Text(_error!,
                        style: rText(
                            size: 13,
                            weight: FontWeight.w600,
                            color: RiderColors.danger)),
                  ],
                ],
              ),
            ),
            RiderStickyFooter(
              child: RiderPrimaryBtn(
                  label: l10n.supportSendRequest,
                  icon: PhosphorIconsFill.paperPlaneRight,
                  loading: _sending,
                  onPressed: _send),
            ),
          ],
        ),
      ),
    );
  }
}

/// One ticket's conversation, with a reply box and close / reopen.
class TicketDetailScreen extends StatefulWidget {
  const TicketDetailScreen(
      {super.key, required this.ticketId, this.repository});

  final int ticketId;
  final SupportRepository? repository;

  @override
  State<TicketDetailScreen> createState() => _TicketDetailScreenState();
}

class _TicketDetailScreenState extends State<TicketDetailScreen> {
  late final SupportRepository _repo = widget.repository ?? SupportRepository();
  final _reply = TextEditingController();
  SupportTicket? _ticket;
  bool _failed = false;
  bool _sending = false;
  Timer? _poll;

  AppLifecycleListener? _lifecycle;

  @override
  void initState() {
    super.initState();
    SupportSignals.openTicketId = widget.ticketId;
    SupportSignals.changed.addListener(_onSignal);
    _refresh();
    _startPoll();
    _lifecycle = AppLifecycleListener(
      onResume: () {
        _refresh();
        _startPoll();
      },
      onHide: () {
        _poll?.cancel();
        _poll = null;
      },
    );
  }

  void _startPoll() {
    _poll ??= Timer.periodic(const Duration(seconds: 20), (_) => _refresh());
  }

  /// A support push about this ticket: show the reply now.
  void _onSignal() {
    final (id, _) = SupportSignals.changed.value;
    if (id == null || id == widget.ticketId) _refresh();
  }

  @override
  void dispose() {
    if (SupportSignals.openTicketId == widget.ticketId) {
      SupportSignals.openTicketId = null;
    }
    SupportSignals.changed.removeListener(_onSignal);
    _lifecycle?.dispose();
    _poll?.cancel();
    _reply.dispose();
    unawaited(RiderInbox.maybe?.refreshSupportUnread());
    super.dispose();
  }

  Future<void> _refresh() async {
    try {
      final ticket = await _repo.ticket(widget.ticketId);
      if (mounted) {
        setState(() {
          _ticket = ticket;
          _failed = false;
        });
      }
    } catch (_) {
      if (mounted) setState(() => _failed = true);
    }
  }

  /// Runs a ticket action; true when the server accepted it.
  Future<bool> _run(Future<SupportTicket> Function() action) async {
    if (_sending) return false;
    setState(() => _sending = true);
    try {
      final ticket = await action();
      if (mounted) setState(() => _ticket = ticket);
      return true;
    } catch (error) {
      RiderState.showError(error);
      return false;
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  /// Sends the reply. The typed text is cleared only once it went through:
  /// a failed send (offline, 422, throttled) keeps it for another try.
  Future<void> _send() async {
    final text = _reply.text.trim();
    if (text.isEmpty) return;
    final sent = await _run(() => _repo.reply(widget.ticketId, text));
    // Only if the field still holds what was sent (the rider may have
    // started editing meanwhile).
    if (sent && mounted && _reply.text.trim() == text) _reply.clear();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final ticket = _ticket;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: RiderColors.overlay,
      child: Scaffold(
        backgroundColor: RiderColors.page,
        body: Column(
          children: [
            RiderPageHeader(
              leading: const BackBtn(),
              title: ticket == null
                  ? l10n.supportTicketsTitle
                  : JobFormat.ltr(ticket.number),
              trailing: ticket == null
                  ? null
                  : ticket.canClose
                      ? TextButton(
                          onPressed: _sending
                              ? null
                              : () => _run(() => _repo.close(widget.ticketId)),
                          child: Text(l10n.supportClose))
                      : ticket.canReopen
                          ? TextButton(
                              onPressed: _sending
                                  ? null
                                  : () =>
                                      _run(() => _repo.reopen(widget.ticketId)),
                              child: Text(l10n.supportReopen))
                          : null,
            ),
            Expanded(
              child: ticket == null
                  ? Center(
                      child: _failed
                          ? LoadErrorPage(onRetry: _refresh)
                          : CircularProgressIndicator(
                              color: RiderColors.primary))
                  : RefreshIndicator(
                      onRefresh: _refresh,
                      color: RiderColors.primary,
                      child: ListView(
                        padding: const EdgeInsets.all(20),
                        children: [
                          Text(ticket.subject,
                              style: rText(size: 16, weight: FontWeight.w800)),
                          if (ticket.context.isNotEmpty)
                            Text(ticket.context,
                                style: rText(
                                    size: 12.5,
                                    weight: FontWeight.w500,
                                    color: RiderColors.muted)),
                          const SizedBox(height: 14),
                          for (final message in ticket.messages)
                            Align(
                              alignment: message.fromMe
                                  ? AlignmentDirectional.centerEnd
                                  : AlignmentDirectional.centerStart,
                              child: Container(
                                constraints: BoxConstraints(
                                    maxWidth: MediaQuery.sizeOf(context).width *
                                        0.78),
                                margin: const EdgeInsets.only(bottom: 10),
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: message.fromMe
                                      ? RiderColors.primary
                                      : RiderColors.surface,
                                  borderRadius: BorderRadius.circular(16),
                                  border: message.fromMe
                                      ? null
                                      : Border.all(color: RiderColors.border),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                        message.fromMe
                                            ? l10n.supportYou
                                            : (message.authorName ??
                                                l10n.supportAgent),
                                        style: rText(
                                            size: 11.5,
                                            weight: FontWeight.w700,
                                            color: message.fromMe
                                                ? Colors.white70
                                                : RiderColors.muted)),
                                    const SizedBox(height: 2),
                                    Text(message.body,
                                        style: rText(
                                            size: 14,
                                            weight: FontWeight.w500,
                                            color: message.fromMe
                                                ? Colors.white
                                                : RiderColors.ink)),
                                    for (final url in message.attachments) ...[
                                      const SizedBox(height: 8),
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(10),
                                        child: Image.network(url,
                                            height: 150,
                                            fit: BoxFit.cover,
                                            errorBuilder: (_, __, ___) =>
                                                const SizedBox.shrink()),
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
            ),
            if (ticket != null)
              ticket.canReply
                  ? Container(
                      color: RiderColors.surface,
                      padding: EdgeInsets.fromLTRB(
                          12, 8, 8, 8 + MediaQuery.paddingOf(context).bottom),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: _reply,
                              minLines: 1,
                              maxLines: 4,
                              textCapitalization: TextCapitalization.sentences,
                              decoration: InputDecoration(
                                hintText: l10n.supportReplyHint,
                                isDense: true,
                                border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(22)),
                              ),
                            ),
                          ),
                          IconButton(
                            tooltip: l10n.supportSend,
                            onPressed: _sending ? null : _send,
                            icon: PhosphorIcon(
                                PhosphorIconsFill.paperPlaneRight,
                                color: RiderColors.primary),
                          ),
                        ],
                      ),
                    )
                  : Container(
                      width: double.infinity,
                      color: RiderColors.surface,
                      padding: EdgeInsets.fromLTRB(16, 14, 16,
                          14 + MediaQuery.paddingOf(context).bottom),
                      child: Text(l10n.supportClosedNote,
                          textAlign: TextAlign.center,
                          style: rText(
                              size: 12.5,
                              weight: FontWeight.w500,
                              color: RiderColors.muted)),
                    ),
          ],
        ),
      ),
    );
  }
}

/// Opens the rider's tickets (Profile → Help).
void openSupportTickets() => AppNav.toSupportTickets();
