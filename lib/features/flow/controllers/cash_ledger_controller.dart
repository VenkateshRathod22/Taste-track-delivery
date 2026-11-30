import 'package:get/get.dart';

import '../../../core/config/app_config_controller.dart';
import '../../../core/models/cash_ledger.dart';
import '../../../core/state/rider_state.dart';
import '../../../core/notifications/rider_inbox.dart';

class CashLedgerController extends GetxController {
  final ledger = Rxn<CashLedger>();
  final loading = true.obs;
  final failed = false.obs;
  final loadingMore = false.obs;
  final moreFailed = false.obs;

  /// Bumped on every reload so a slow "next page" can't land on a fresh list.
  int _generation = 0;

  RiderState get _state => Get.find<RiderState>();

  String? get supportPhone =>
      Get.find<AppConfigController>().market.supportPhone;

  @override
  void onInit() {
    super.onInit();
    load();
    // Seen: the cash settlement notices stop counting as unread.
    RiderInbox.maybe?.markAreaRead(InboxArea.cash);
  }

  Future<void> load() async {
    final generation = ++_generation;
    loading.value = true;
    failed.value = false;
    moreFailed.value = false;
    try {
      final first = await _state.repository.cash();
      if (generation != _generation) return;
      ledger.value = first;
      // Keep the cap check on the request screen in step.
      _state.cash.value = first;
    } catch (error) {
      if (generation != _generation) return;
      failed.value = true;
      if (ledger.value != null) RiderState.showError(error);
    } finally {
      if (generation == _generation) loading.value = false;
    }
  }

  Future<void> loadMore() async {
    final current = ledger.value;
    if (current == null || !current.hasMore || loadingMore.value) return;
    final generation = _generation;
    loadingMore.value = true;
    moreFailed.value = false;
    try {
      final next = await _state.repository.cash(page: current.page + 1);
      if (generation != _generation) return;
      ledger.value = current.appending(next);
    } catch (_) {
      if (generation == _generation) moreFailed.value = true;
    } finally {
      loadingMore.value = false;
    }
  }
}
