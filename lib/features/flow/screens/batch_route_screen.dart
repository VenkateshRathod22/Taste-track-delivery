import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:phosphor_icons/phosphor_icons.dart';

import '../../../core/i18n/l10n.dart';
import '../../../core/models/rider_job.dart';
import '../../../core/models/route_stop.dart';
import '../../../core/theme/rider_colors.dart';
import '../../../core/widgets/rider_ui.dart';
import '../controllers/batch_route_controller.dart';
import '../widgets/job_format.dart';
import '../widgets/state_cards.dart';

/// Every job the rider is carrying as one ordered list of stops.
class BatchRouteScreen extends GetView<BatchRouteController> {
  const BatchRouteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Obx(() => AnnotatedRegion<SystemUiOverlayStyle>(
          value: RiderColors.overlay,
          child: Scaffold(
            backgroundColor: RiderColors.page,
            body: Builder(builder: (context) {
              final jobs = controller.jobs;
              // Pickups first, then drops — collect everything before delivering.
              final stops = <(RiderJob, bool)>[
                for (final job in jobs) (job, true),
                for (final job in jobs) (job, false),
              ];
              final next = stops.firstWhereOrNull(
                  (s) => _state(s.$1, s.$2) == RouteStopState.current);
              final distance = controller.summedTripDistance;
              final currency = controller.currency;

              return Column(
                children: [
                  RiderPageHeader(
                    leading: const BackBtn(),
                    title: l10n.routeTitle,
                    trailing: RiderBadge(
                        label: l10n.flowRouteStops(stops.length),
                        variant: RiderBadgeVariant.soft,
                        icon: PhosphorIconsFill.stack),
                  ),
                  Expanded(
                    child: ListView(
                      padding: const EdgeInsets.only(top: 14),
                      children: [
                        RiderCard(
                          padding: const EdgeInsets.all(14),
                          child: Row(
                            children: [
                              _stat(l10n.routeJobs,
                                  JobFormat.number(jobs.length)),
                              _divider(),
                              _stat(
                                  l10n.flowRouteDistanceSum,
                                  distance == null
                                      ? '—'
                                      : JobFormat.distance(distance)),
                              _divider(),
                              _stat(
                                  l10n.jobPayoutLabel,
                                  currency == null &&
                                          jobs.length > 1 &&
                                          jobs.any((j) => j.currency != null)
                                      ? '—'
                                      : JobFormat.money(controller.totalPayout,
                                          currency: currency),
                                  accent: true),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(22, 0, 22, 12),
                          child: Text(l10n.flowRouteOrderHint,
                              style: rText(
                                  size: 11.5,
                                  weight: FontWeight.w500,
                                  color: RiderColors.muted,
                                  height: 1.4)),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Column(
                            children: [
                              for (var i = 0; i < stops.length; i++)
                                GestureDetector(
                                  onTap: () => controller.open(stops[i].$1),
                                  child: RiderProgressStep(
                                    title: stops[i].$2
                                        ? l10n.routePickupAt(
                                            stops[i].$1.pickupName ??
                                                JobFormat.orderNumber(
                                                    stops[i].$1.number))
                                        : l10n.routeDropTo(
                                            stops[i].$1.dropName ??
                                                JobFormat.orderNumber(
                                                    stops[i].$1.number)),
                                    subtitle: [
                                      JobFormat.orderNumber(stops[i].$1.number),
                                      if (!stops[i].$2 &&
                                          stops[i].$1.distanceKm != null)
                                        JobFormat.distance(
                                            stops[i].$1.distanceKm!),
                                      if (!stops[i].$2 && stops[i].$1.isCod)
                                        l10n.badgeCollect(JobFormat.money(
                                            stops[i].$1.collectAmount ?? 0,
                                            currency: stops[i].$1.currency)),
                                    ].join(' · '),
                                    state: _state(stops[i].$1, stops[i].$2),
                                    isPickup: stops[i].$2,
                                    showLine: i < stops.length - 1,
                                  ),
                                ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 82),
                      ],
                    ),
                  ),
                  if (next != null)
                    RiderStickyFooter(
                      child: RiderPrimaryBtn(
                        label: l10n.routeOpenNext,
                        icon: PhosphorIconsFill.navigationArrow,
                        onPressed: () => controller.open(next.$1),
                      ),
                    ),
                ],
              );
            }),
          ),
        ));
  }

  RouteStopState _state(RiderJob job, bool pickup) {
    final collected = job.isCollected || job.stage == RiderStage.delivered;
    if (pickup) {
      if (collected) return RouteStopState.done;
      final firstPending =
          controller.jobs.firstWhereOrNull((j) => !j.isCollected);
      return firstPending?.id == job.id
          ? RouteStopState.current
          : RouteStopState.todo;
    }
    if (job.stage == RiderStage.delivered) return RouteStopState.done;
    final allCollected = controller.jobs.every((j) => j.isCollected);
    if (!allCollected) return RouteStopState.todo;
    final firstDrop = controller.jobs
        .firstWhereOrNull((j) => j.stage != RiderStage.delivered);
    return firstDrop?.id == job.id
        ? RouteStopState.current
        : RouteStopState.todo;
  }

  Widget _stat(String label, String value, {bool accent = false}) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: rText(
                  size: 11, weight: FontWeight.w500, color: RiderColors.muted)),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: AlignmentDirectional.centerStart,
            child: Text(value,
                style: rMono(
                    size: 15,
                    weight: FontWeight.w800,
                    color:
                        accent ? RiderColors.primaryStrong : RiderColors.ink)),
          ),
        ],
      ),
    );
  }

  Widget _divider() => Container(
      width: 1,
      height: 30,
      margin: const EdgeInsets.symmetric(horizontal: 14),
      color: RiderColors.border);
}
