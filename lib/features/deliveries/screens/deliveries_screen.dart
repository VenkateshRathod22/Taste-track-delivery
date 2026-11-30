import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/widgets/load_error.dart';
import '../../../core/theme/rider_colors.dart';
import '../../../core/widgets/rider_ui.dart';
import '../../flow/widgets/job_card.dart';
import '../controllers/deliveries_controller.dart';

class DeliveriesScreen extends GetView<DeliveriesController> {
  const DeliveriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Obx(() => AnnotatedRegion<SystemUiOverlayStyle>(
          value: RiderColors.overlay,
          child: Scaffold(
            backgroundColor: RiderColors.page,
            body: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                RiderPageHeader(title: l10n.navDeliveries),
                const SizedBox(height: 12),
                RiderSegTabs(
                  labels: [l10n.tabActive, l10n.tabToday, l10n.tabHistory],
                  selected: controller.tab.value,
                  onSelected: (i) {
                    controller.tab.value = i;
                    if (i == 1 && !controller.todayComplete) {
                      controller.loadMore();
                    }
                  },
                ),
                Expanded(
                  child: RefreshIndicator(
                    onRefresh: controller.refreshHistory,
                    color: RiderColors.primary,
                    child: _list(l10n),
                  ),
                ),
              ],
            ),
          ),
        ));
  }

  Widget _list(AppLocalizations l10n) {
    final tab = controller.tab.value;
    final jobs = controller.visible;
    final loading = controller.loading.value;
    final failed = tab == 0
        ? controller.state.activeError.value
        : controller.loadFailed.value;
    final showMore = controller.showMore;

    if (jobs.isEmpty) {
      return ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.only(top: 40),
        children: [
          if (failed)
            LoadErrorPage(
                onRetry: tab == 0
                    ? controller.state.refreshJobs
                    : controller.refreshHistory)
          else if (loading && tab != 0)
            Padding(
              padding: const EdgeInsets.all(30),
              child: Center(
                  child: CircularProgressIndicator(color: RiderColors.primary)),
            )
          else ...[
            const SizedBox(height: 20),
            Center(
                child: PhosphorIcon(PhosphorIconsRegular.package,
                    size: 34, color: RiderColors.muted)),
            const SizedBox(height: 10),
            Center(
              child: Text(
                switch (tab) {
                  0 => l10n.deliveriesNoActive,
                  1 => l10n.histNoneToday,
                  _ => l10n.deliveriesNone,
                },
                textAlign: TextAlign.center,
                style: rText(
                    size: 13.5,
                    weight: FontWeight.w500,
                    color: RiderColors.muted),
              ),
            ),
          ],
        ],
      );
    }

    return ListView.builder(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.only(top: 4, bottom: 16),
      itemCount: jobs.length + (showMore ? 1 : 0),
      itemBuilder: (_, i) {
        if (i == jobs.length) {
          if (failed) {
            return LoadErrorInline(
              title: l10n.loadErrorMore,
              margin: const EdgeInsets.fromLTRB(20, 8, 20, 12),
              onRetry: controller.loadMore,
            );
          }
          // Reached the end: fetch the next page after this frame.
          WidgetsBinding.instance
              .addPostFrameCallback((_) => controller.loadMore());
          return Padding(
            padding: const EdgeInsets.all(18),
            child: Center(
                child: SizedBox(
                    width: 22,
                    height: 22,
                    child: CircularProgressIndicator(
                        strokeWidth: 2.4, color: RiderColors.primary))),
          );
        }
        final job = jobs[i];
        return JobCard(
          job: job,
          highlighted: !job.isDelivered,
          onTap: () => controller.open(job),
          primaryLabel: job.isDelivered ? null : l10n.actionContinueDelivery,
          primaryIcon: PhosphorIconsFill.navigationArrow,
          onPrimary: job.isDelivered ? null : () => controller.open(job),
        );
      },
    );
  }
}
