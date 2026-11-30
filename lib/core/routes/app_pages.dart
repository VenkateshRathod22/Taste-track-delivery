import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import '../../features/inbox/screens/inbox_screen.dart';

import '../../features/account/screens/account_deletion_screen.dart';
import '../../features/support/screens/support_screens.dart';

import '../../features/earnings/controllers/payouts_controller.dart';
import '../../features/earnings/screens/payouts_screen.dart';
import '../../features/flow/controllers/chat_controller.dart';
import '../../features/flow/screens/batch_route_screen.dart';
import '../../features/flow/screens/chat_screen.dart';
import '../../features/flow/screens/cash_ledger_screen.dart';
import '../../features/flow/screens/delivery_flow_screen.dart';
import '../../features/flow/screens/incoming_request_screen.dart';
import '../../features/flow/screens/proof_of_delivery_screen.dart';
import '../../features/onboarding/screens/documents_screen.dart';
import '../../features/onboarding/screens/payout_screen.dart';
import '../../features/onboarding/screens/personal_info_screen.dart';
import '../../features/onboarding/screens/sign_in_screen.dart';
import '../../features/onboarding/screens/splash_screen.dart';
import '../../features/onboarding/screens/under_review_screen.dart';
import '../../features/onboarding/screens/vehicle_screen.dart';
import '../../features/profile/screens/appearance_screen.dart';
import '../../features/profile/screens/language_screen.dart';
import '../../shell/main_shell.dart';
import '../bindings/main_binding.dart';
import '../bindings/route_bindings.dart';
import 'app_routes.dart';

abstract final class AppPages {
  static const initial = AppRoutes.splash;

  static final routes = <GetPage<dynamic>>[
    GetPage(
        name: AppRoutes.splash,
        page: () => const SplashScreen(),
        binding: SplashBinding()),
    GetPage(
        name: AppRoutes.signIn,
        page: () => const SignInScreen(),
        binding: SignInBinding()),
    GetPage(
        name: AppRoutes.personalInfo,
        page: () => const PersonalInfoScreen(),
        binding: PersonalInfoBinding()),
    GetPage(
        name: AppRoutes.vehicle,
        page: () => const VehicleScreen(),
        binding: VehicleBinding()),
    GetPage(
        name: AppRoutes.documents,
        page: () => const DocumentsScreen(),
        binding: DocumentsBinding()),
    GetPage(
        name: AppRoutes.payout,
        page: () => const PayoutScreen(),
        binding: PayoutBinding()),
    GetPage(
        name: AppRoutes.underReview,
        page: () => const UnderReviewScreen(),
        binding: UnderReviewBinding()),
    GetPage(
        name: AppRoutes.main,
        page: () => const MainShell(),
        binding: MainBinding()),
    GetPage(
        name: AppRoutes.incomingRequest,
        page: () => const IncomingRequestScreen(),
        binding: IncomingRequestBinding()),
    GetPage(
        name: AppRoutes.deliveryFlow,
        page: () => const DeliveryFlowScreen(),
        binding: DeliveryFlowBinding()),
    GetPage(
        name: AppRoutes.proofOfDelivery,
        page: () => const ProofOfDeliveryScreen(),
        binding: ProofOfDeliveryBinding()),
    GetPage(
        name: AppRoutes.batchRoute,
        page: () => const BatchRouteScreen(),
        binding: BatchRouteBinding()),
    GetPage(
        name: AppRoutes.cashLedger,
        page: () => const CashLedgerScreen(),
        binding: CashLedgerBinding()),
    GetPage(name: AppRoutes.language, page: () => const LanguageScreen()),
    GetPage(name: AppRoutes.appearance, page: () => const AppearanceScreen()),
    GetPage(
        name: AppRoutes.riderChat,
        page: () => const ChatScreen(),
        binding: ChatBinding()),
    GetPage(
        name: AppRoutes.riderPayouts,
        page: () => const PayoutsScreen(),
        binding: PayoutsBinding()),
    GetPage(
        name: AppRoutes.supportTickets,
        page: () => const SupportTicketsScreen()),
    GetPage(
        name: AppRoutes.supportTicket,
        page: () {
          final id = Get.arguments as int;
          return TicketDetailScreen(key: ValueKey(id), ticketId: id);
        }),
    GetPage(name: AppRoutes.riderInbox, page: () => const InboxScreen()),
    GetPage(
        name: AppRoutes.accountDeletion,
        page: () => const AccountDeletionScreen(),
        binding: AccountDeletionBinding()),
  ];
}
