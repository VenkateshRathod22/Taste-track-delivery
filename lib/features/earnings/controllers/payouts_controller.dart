import 'package:get/get.dart';

import '../../../core/models/rider_earnings.dart';
import '../../../core/state/rider_state.dart';
import '../../../core/notifications/rider_inbox.dart';

class PayoutsBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(PayoutsController());
  }
}

/// Payments the platform has made to the rider, newest first.
class PayoutsController extends GetxController {
  final payouts = <RiderPayout>[].obs;
  final loading = true.obs;
  final failed = false.obs;
  final hasMore = false.obs;
  int _page = 0;
  int _generation = 0;

  RiderState get _state => Get.find<RiderState>();

  @override
  void onInit() {
    super.onInit();
    load();
    // Seen: the payout notices stop counting as unread.
    RiderInbox.maybe?.markAreaRead(InboxArea.payouts);
  }

  Future<void> load() async {
    final generation = ++_generation;
    loading.value = true;
    failed.value = false;
    try {
      final first = await _state.repository.payouts();
      if (generation != _generation) return;
      payouts.assignAll(first.payouts);
      _page = first.page;
      hasMore.value = first.hasMore;
    } catch (_) {
      if (generation == _generation) failed.value = true;
    } finally {
      if (generation == _generation) loading.value = false;
    }
  }

  Future<void> loadMore() async {
    if (loading.value || !hasMore.value) return;
    final generation = _generation;
    loading.value = true;
    try {
      final next = await _state.repository.payouts(page: _page + 1);
      if (generation != _generation) return;
      payouts.addAll(next.payouts);
      _page = next.page;
      hasMore.value = next.hasMore;
    } catch (error) {
      if (generation == _generation) RiderState.showError(error);
    } finally {
      if (generation == _generation) loading.value = false;
    }
  }
}
