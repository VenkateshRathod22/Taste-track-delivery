import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/navigation/app_nav.dart';
import '../../../core/notifications/rider_inbox.dart';
import '../../../core/theme/rider_colors.dart';
import '../../../core/widgets/rider_ui.dart';
import '../../flow/widgets/state_cards.dart';

/// Profile → Notifications: the payout, cash, document, support and account
/// notices this phone received (RiderInbox), newest first. A tap opens the
/// screen it's about and marks it read.
class InboxScreen extends StatefulWidget {
  const InboxScreen({super.key, this.inbox});

  final RiderInbox? inbox;

  @override
  State<InboxScreen> createState() => _InboxScreenState();
}

class _InboxScreenState extends State<InboxScreen> {
  RiderInbox get _inbox => widget.inbox ?? Get.find<RiderInbox>();

  @override
  void initState() {
    super.initState();
    _inbox.load();
    _inbox.refreshSupportUnread();
  }

  Future<void> _open(InboxItem item) async {
    await _inbox.markRead(item.id);
    switch (item.area) {
      case InboxArea.payouts:
        await AppNav.toRiderPayouts();
      case InboxArea.cash:
        await AppNav.toCashLedger();
      case InboxArea.documents:
        await AppNav.toDocuments();
      case InboxArea.support:
        final ticket = item.ticketId;
        await (ticket != null
            ? AppNav.toSupportTicket(ticket)
            : AppNav.toSupportTickets());
      case InboxArea.account:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: RiderColors.overlay,
      child: Scaffold(
        backgroundColor: RiderColors.page,
        body: Obx(() {
          final items = _inbox.items.toList();
          final unread = items.where((i) => !i.read).length;
          return Column(
            children: [
              RiderPageHeader(
                leading: const BackBtn(),
                title: l10n.inboxTitle,
                trailing: unread == 0
                    ? null
                    : TextButton(
                        onPressed: _inbox.markAllRead,
                        child: Text(l10n.inboxMarkAllRead)),
              ),
              Expanded(
                child: RefreshIndicator(
                  color: RiderColors.primary,
                  onRefresh: _inbox.load,
                  child: items.isEmpty
                      ? ListView(
                          physics: const AlwaysScrollableScrollPhysics(),
                          padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
                          children: [
                            EmptyStateCard(
                                icon: PhosphorIconsRegular.bellSimple,
                                text: l10n.inboxEmpty),
                          ],
                        )
                      : ListView.builder(
                          physics: const AlwaysScrollableScrollPhysics(),
                          padding: const EdgeInsets.only(top: 12, bottom: 16),
                          itemCount: items.length,
                          itemBuilder: (_, i) => _row(items[i], locale: locale),
                        ),
                ),
              ),
            ],
          );
        }),
      ),
    );
  }

  Widget _row(InboxItem item, {required String locale}) {
    final icon = switch (item.area) {
      InboxArea.payouts => PhosphorIconsFill.bank,
      InboxArea.cash => PhosphorIconsFill.money,
      InboxArea.documents => PhosphorIconsFill.fileText,
      InboxArea.support => PhosphorIconsFill.lifebuoy,
      InboxArea.account => PhosphorIconsFill.userCircle,
    };
    final when = DateFormat.MMMd(locale).add_jm().format(item.at.toLocal());
    return RiderCard(
      padding: const EdgeInsets.all(14),
      onTap: () => _open(item),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
                color: RiderColors.primarySoft,
                borderRadius: BorderRadius.circular(10)),
            child: Center(
                child:
                    PhosphorIcon(icon, size: 18, color: RiderColors.primary)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if ((item.title ?? '').isNotEmpty)
                  Text(item.title!,
                      style: rText(
                          size: 14,
                          weight:
                              item.read ? FontWeight.w600 : FontWeight.w800)),
                if ((item.body ?? '').isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Text(item.body!,
                      style: rText(
                          size: 12.5,
                          weight: FontWeight.w500,
                          color: RiderColors.muted,
                          height: 1.4)),
                ],
                const SizedBox(height: 4),
                Text(when,
                    style: rText(
                        size: 11.5,
                        weight: FontWeight.w500,
                        color: RiderColors.muted)),
              ],
            ),
          ),
          if (!item.read)
            Padding(
              padding: const EdgeInsetsDirectional.only(start: 8, top: 4),
              child: Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                      color: RiderColors.danger, shape: BoxShape.circle)),
            ),
        ],
      ),
    );
  }
}
