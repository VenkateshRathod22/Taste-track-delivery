import 'package:get/get.dart';

import '../../features/earnings/controllers/payouts_controller.dart';
import '../../features/flow/controllers/batch_route_controller.dart';
import '../../features/flow/controllers/cash_ledger_controller.dart';
import '../../features/flow/controllers/chat_controller.dart';
import '../../features/flow/controllers/delivery_flow_controller.dart';
import '../../features/flow/controllers/incoming_request_controller.dart';
import '../../features/flow/controllers/proof_of_delivery_controller.dart';
import '../../features/onboarding/controllers/documents_controller.dart';
import '../../features/onboarding/controllers/payout_controller.dart';
import '../../features/onboarding/controllers/personal_info_controller.dart';
import '../../features/onboarding/controllers/sign_in_controller.dart';
import '../../features/onboarding/controllers/splash_controller.dart';
import '../../features/onboarding/controllers/under_review_controller.dart';
import '../../features/onboarding/controllers/vehicle_controller.dart';
import '../routes/app_routes.dart';
import 'main_binding.dart';

// Every binding here runs from its GetPage (see app_pages.dart) while that
// route is being built, so GetX links the controller to the route and
// deletes it when the route is disposed: each visit gets a fresh controller.
// Never call `dependencies()` by hand before navigating — the controller
// would be linked to the *previous* route instead (audit B1).
//
// GetX 4.7 can't hold two live routes with the same controller type (the
// newer one is closed when the older is disposed), so AppNav never stacks a
// route twice and waits for a popped route's controller to be deleted
// before pushing that route again — see [routeControllerRegistered].

class SplashBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(SplashController());
  }
}

class SignInBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(SignInController());
  }
}

class PersonalInfoBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(PersonalInfoController());
  }
}

class VehicleBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(VehicleController());
  }
}

class DocumentsBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(DocumentsController());
  }
}

class PayoutBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(PayoutController());
  }
}

class UnderReviewBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(UnderReviewController());
  }
}

class IncomingRequestBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(IncomingRequestController());
  }
}

class DeliveryFlowBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(DeliveryFlowController());
  }
}

class ProofOfDeliveryBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(ProofOfDeliveryController());
  }
}

class BatchRouteBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(BatchRouteController());
  }
}

class CashLedgerBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(CashLedgerController());
  }
}

/// Whether the controller [route]'s binding creates is still in memory —
/// true right after that route was popped/removed, until GetX disposes it.
bool routeControllerRegistered(String route) => switch (route) {
      AppRoutes.splash => Get.isRegistered<SplashController>(),
      AppRoutes.signIn => Get.isRegistered<SignInController>(),
      AppRoutes.personalInfo => Get.isRegistered<PersonalInfoController>(),
      AppRoutes.vehicle => Get.isRegistered<VehicleController>(),
      AppRoutes.documents => Get.isRegistered<DocumentsController>(),
      AppRoutes.payout => Get.isRegistered<PayoutController>(),
      AppRoutes.underReview => Get.isRegistered<UnderReviewController>(),
      AppRoutes.main => MainBinding.isRegistered,
      AppRoutes.incomingRequest =>
        Get.isRegistered<IncomingRequestController>(),
      AppRoutes.deliveryFlow => Get.isRegistered<DeliveryFlowController>(),
      AppRoutes.proofOfDelivery =>
        Get.isRegistered<ProofOfDeliveryController>(),
      AppRoutes.batchRoute => Get.isRegistered<BatchRouteController>(),
      AppRoutes.cashLedger => Get.isRegistered<CashLedgerController>(),
      AppRoutes.riderChat => Get.isRegistered<ChatController>(),
      AppRoutes.riderPayouts => Get.isRegistered<PayoutsController>(),
      _ => false,
    };
