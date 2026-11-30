import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../core/notifications/rider_inbox.dart';
import '../core/theme/rider_colors.dart';
import '../core/widgets/rider_ui.dart';
import '../features/dashboard/screens/dashboard_screen.dart';
import '../features/deliveries/screens/deliveries_screen.dart';
import '../features/earnings/screens/earnings_screen.dart';
import '../features/profile/screens/profile_screen.dart';
import 'main_shell_controller.dart';

class MainShell extends GetView<MainShellController> {
  const MainShell({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: RiderColors.page,
      body: Obx(
        () => IndexedStack(
          index: controller.currentIndex.value,
          children: const [
            DashboardScreen(),
            DeliveriesScreen(),
            EarningsScreen(),
            ProfileScreen(),
          ],
        ),
      ),
      bottomNavigationBar: Obx(() {
        // Unread notices: payouts / cash on Earnings, documents / support /
        // account on Profile.
        final inbox = RiderInbox.maybe;
        final money = (inbox?.unread(InboxArea.payouts) ?? 0) +
            (inbox?.unread(InboxArea.cash) ?? 0);
        final profile = (inbox?.unread(InboxArea.documents) ?? 0) +
            (inbox?.unread(InboxArea.account) ?? 0) +
            (inbox?.supportBadge ?? 0);
        return RiderBottomNav(
          currentIndex: controller.currentIndex.value,
          onTap: controller.onTabTapped,
          dots: {
            if (money > 0) 2,
            if (profile > 0) 3,
          },
        );
      }),
    );
  }
}
