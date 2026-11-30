import 'package:get/get.dart';

import '../../../core/models/rider_job.dart';
import '../../../core/state/rider_state.dart';

class BatchRouteController extends GetxController {
  RiderState get state => Get.find<RiderState>();

  /// Jobs still on the road, in the order they were accepted.
  List<RiderJob> get jobs => state.carrying;

  double get totalPayout => jobs.fold(0, (sum, job) => sum + job.payout);

  /// The jobs' shared currency, or null when they differ or aren't given.
  String? get currency {
    final codes = jobs.map((j) => j.currency).toSet();
    return codes.length == 1 ? codes.first : null;
  }

  /// The sum of each job's own store→customer distance. Not the length of
  /// the combined route — the screen labels it that way.
  double? get summedTripDistance {
    final known = jobs.where((j) => j.distanceKm != null);
    if (known.isEmpty) return null;
    return known.fold<double>(0, (sum, j) => sum + j.distanceKm!);
  }

  void open(RiderJob job) => state.openJob(job);
}
