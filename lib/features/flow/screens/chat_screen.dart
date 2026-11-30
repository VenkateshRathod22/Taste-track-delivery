import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/widgets/load_error.dart';
import '../../../core/models/rider_chat.dart';
import '../../../core/theme/rider_colors.dart';
import '../../../core/widgets/rider_ui.dart';
import '../controllers/chat_controller.dart';
import '../widgets/job_format.dart';
import '../widgets/state_cards.dart';

class ChatScreen extends GetView<ChatController> {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final job = controller.job;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: RiderColors.overlay,
      child: Scaffold(
        backgroundColor: RiderColors.page,
        body: Column(
          children: [
            Obx(() => RiderPageHeader(
                  leading: const BackBtn(),
                  title: controller.counterpart.value ?? l10n.customerFallback,
                  trailing: job == null
                      ? null
                      : RiderBadge(
                          label: JobFormat.orderNumber(job.number),
                          variant: RiderBadgeVariant.neutral),
                )),
            Expanded(
              child: Obx(() {
                if (controller.loading.value && controller.messages.isEmpty) {
                  return Center(
                      child: CircularProgressIndicator(
                          color: RiderColors.primary));
                }
                if (controller.failed.value) {
                  return ListView(
                    padding: const EdgeInsets.only(top: 40),
                    children: [
                      LoadErrorPage(onRetry: controller.open),
                    ],
                  );
                }
                final messages = controller.messages.toList();
                if (messages.isEmpty) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(32),
                      child: Text(l10n.chatEmpty,
                          textAlign: TextAlign.center,
                          style: rText(
                              size: 13,
                              weight: FontWeight.w500,
                              color: RiderColors.muted,
                              height: 1.45)),
                    ),
                  );
                }
                return ListView.builder(
                  controller: controller.scroll,
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                  itemCount: messages.length,
                  itemBuilder: (_, i) => _Bubble(message: messages[i]),
                );
              }),
            ),
            _composer(context, l10n),
          ],
        ),
      ),
    );
  }

  Widget _composer(BuildContext context, AppLocalizations l10n) {
    return Container(
      padding: EdgeInsets.fromLTRB(
          12, 10, 12, 10 + MediaQuery.paddingOf(context).bottom),
      decoration: BoxDecoration(
        color: RiderColors.surface,
        border: Border(top: BorderSide(color: RiderColors.border)),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: controller.input,
              minLines: 1,
              maxLines: 4,
              maxLength: 2000,
              textInputAction: TextInputAction.newline,
              style: rText(size: 14, weight: FontWeight.w500),
              decoration: InputDecoration(
                counterText: '',
                hintText: l10n.chatHint,
                hintStyle: rText(
                    size: 14,
                    weight: FontWeight.w500,
                    color: RiderColors.muted),
                filled: true,
                fillColor: RiderColors.field,
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide.none),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Obx(() => RiderIconBtn(
                icon: PhosphorIconsFill.paperPlaneRight,
                onTap: controller.sending.value ? null : controller.send,
              )),
        ],
      ),
    );
  }
}

class _Bubble extends StatelessWidget {
  const _Bubble({required this.message});

  final RiderChatMessage message;

  @override
  Widget build(BuildContext context) {
    final mine = message.mine;
    return Align(
      alignment: mine
          ? AlignmentDirectional.centerEnd
          : AlignmentDirectional.centerStart,
      child: Container(
        constraints:
            BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width * 0.75),
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 9),
        decoration: BoxDecoration(
          color: mine ? RiderColors.primary : RiderColors.surface,
          borderRadius: BorderRadiusDirectional.only(
            topStart: const Radius.circular(16),
            topEnd: const Radius.circular(16),
            bottomStart: Radius.circular(mine ? 16 : 4),
            bottomEnd: Radius.circular(mine ? 4 : 16),
          ),
          border: mine ? null : Border.all(color: RiderColors.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(message.body,
                style: rText(
                    size: 14,
                    weight: FontWeight.w500,
                    height: 1.4,
                    color: mine ? RiderColors.onPrimary : RiderColors.ink)),
            const SizedBox(height: 2),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (message.createdAt != null)
                  Text(JobFormat.time(message.createdAt!),
                      style: rText(
                          size: 10,
                          weight: FontWeight.w500,
                          color: mine
                              ? RiderColors.onPrimary.withValues(alpha: 0.75)
                              : RiderColors.muted)),
                if (message.pending) ...[
                  const SizedBox(width: 4),
                  PhosphorIcon(PhosphorIconsRegular.clock,
                      size: 11,
                      color: RiderColors.onPrimary.withValues(alpha: 0.75)),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}
