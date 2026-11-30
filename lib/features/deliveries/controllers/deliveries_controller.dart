import 'package:get/get.dart';

import '../../../core/data/rider_repository.dart';
import '../../../core/models/rider_job.dart';
import '../../../core/state/rider_state.dart';
import '../screens/delivery_detail_sheet.dart';

class DeliveriesController extends GetxController {
  final tab = 0.obs;
  final history = <RiderJob>[].obs;
  final loading = false.obs;
  final hasMore = true.obs;
  final loadFailed = false.obs;

  /// Orders and parcels merged newest first across pages; a fresh one per
  /// refresh.
  RiderHistoryPager? _pager;

  /// The next successful page replaces the list instead of extending it.
  bool _replaceNext = true;

  /// Bumped on each refresh; a page that was requested before it is thrown
  /// away instead of being appended to the new list.
  int _generation = 0;
  Worker? _deliveredWatch;

  RiderState get state => Get.find<RiderState>();

  @override
  void onInit() {
    super.onInit();
    // A delivery just finished: Today and History should include it.
    _deliveredWatch = ever<int>(state.deliveredCount, (_) => refreshHistory());
  }

  @override
  void onReady() {
    super.onReady();
    refreshHistory();
  }

  /// "Today" in the rider's market timezone — the same day the server's
  /// "deliveries today" counts, whatever the phone's timezone.
  bool _isToday(DateTime? at) => state.isMarketToday(at);

  /// History is newest-first (finished = delivered or cancelled), so
  /// today's deliveries are in the leading run.
  List<RiderJob> get today => history
      .where((job) => job.isDelivered && _isToday(job.deliveredAt))
      .toList();

  /// Today is complete once a loaded job finished on an earlier day, or
  /// there's nothing more to load.
  bool get todayComplete =>
      !hasMore.value ||
      (history.isNotEmpty &&
          !_isToday(history.last.deliveredAt ?? history.last.cancelledAt));

  List<RiderJob> get visible => switch (tab.value) {
        0 => state.active.toList(),
        1 => today,
        _ => history.toList(),
      };

  /// Whether the current tab is waiting on more pages.
  bool get showMore => switch (tab.value) {
        1 => !todayComplete,
        2 => hasMore.value,
        _ => false,
      };

  Future<void> refreshHistory() async {
    _generation++;
    _pager = null;
    _replaceNext = true;
    hasMore.value = true;
    loadFailed.value = false;
    loading.value = false;
    await Future.wait([state.refreshJobs(), loadMore()]);
  }

  Future<void> loadMore() async {
    if (loading.value || !hasMore.value) return;
    final generation = _generation;
    loading.value = true;
    loadFailed.value = false;
    final pager = _pager ??= state.repository.historyPager();
    try {
      final jobs = await pager.next();
      if (generation != _generation) return;
      if (_replaceNext) {
        _replaceNext = false;
        history.assignAll(jobs);
      } else {
        final known = history.map((j) => j.id).toSet();
        history.addAll(jobs.where((j) => !known.contains(j.id)));
      }
      hasMore.value = pager.hasMore && jobs.isNotEmpty;
    } catch (error) {
      if (generation != _generation) return;
      loadFailed.value = true;
      if (history.isNotEmpty) RiderState.showError(error);
    } finally {
      if (generation == _generation) loading.value = false;
    }
    // Keep paging until all of today's deliveries are in.
    if (generation == _generation &&
        tab.value == 1 &&
        !loadFailed.value &&
        !todayComplete) {
      await loadMore();
    }
  }

  void open(RiderJob job) {
    if (job.isDelivered || job.isCancelled) {
      DeliveryDetailSheet.show(job);
    } else {
      state.openJob(job);
    }
  }

  @override
  void onClose() {
    _deliveredWatch?.dispose();
    super.onClose();
  }
}
