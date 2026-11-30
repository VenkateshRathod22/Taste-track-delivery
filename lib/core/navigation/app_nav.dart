import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../bindings/route_bindings.dart';
import '../models/rider_profile.dart';
import '../routes/app_routes.dart';
import '../../features/onboarding/onboarding_flow.dart';

/// Every navigation in the app goes through here.
///
/// Controllers come only from the GetPage bindings in `app_pages.dart`, so
/// GetX links each one to the route being built and deletes it with that
/// route. AppNav makes that safe under GetX 4.7's rules:
///  * a route already in the stack is never pushed a second time — going
///    "to" it pops back to it instead;
///  * after a route is popped, pushing it again waits until GetX has
///    deleted the old controller, so the new screen gets a fresh one (an
///    incoming request always restarts its countdown).
abstract final class AppNav {
  /// Registered on GetMaterialApp (`navigatorObservers`) in main.dart.
  static final observer = AppNavObserver._();

  static final List<VoidCallback> _mainShownListeners = [];

  /// Runs [listener] (after the frame) whenever the main shell becomes the
  /// top screen — e.g. to open a job from a notification tapped at cold
  /// start once routing has landed. Returns a remover.
  static VoidCallback addMainShownListener(VoidCallback listener) {
    _mainShownListeners.add(listener);
    return () => _mainShownListeners.remove(listener);
  }

  /// Route names in the stack, bottom first (dialogs/sheets are unnamed).
  static List<String> get stack => observer._names;

  static bool isInStack(String route) => observer._names.contains(route);

  /// The top page route's name.
  static String? get topRoute => observer._topName;

  /// True while the main shell is in the stack (on screen or under a flow
  /// screen).
  static bool get isOnMain => isInStack(AppRoutes.main);

  // `binding` is accepted (and ignored) for older call sites: the GetPage
  // binding always runs.
  static Future<void> toNamed(String route,
      {Object? binding, dynamic arguments}) async {
    if (topRoute == route) return;
    if (isInStack(route)) {
      _popTo(route);
      return;
    }
    await _settle(route);
    if (topRoute == route) return;
    Get.toNamed(route, arguments: arguments);
  }

  /// Replaces the top route with [route].
  static Future<void> offNamed(String route,
      {Object? binding, dynamic arguments}) async {
    if (topRoute == route) return;
    if (isInStack(route)) {
      _popTo(route);
      return;
    }
    await _settle(route);
    if (topRoute == route) return;
    Get.offNamed(route, arguments: arguments);
  }

  /// Clears the stack down to [route]. When [route] is already in the stack
  /// it is kept (with its controller and state) and everything else goes.
  static Future<void> offAllNamed(String route,
      {Object? binding, dynamic arguments}) async {
    if (isInStack(route)) {
      _popTo(route);
      _removeBelow(route);
      return;
    }
    await _settle(route);
    Get.offAllNamed(route, arguments: arguments);
  }

  static void back() => pop<Object?>();

  /// Pops the top route, dialog or sheet with [result]. Unlike `Get.back()`
  /// (GetX 4.7), a toast on screen doesn't swallow the pop — `Get.back()`
  /// only closes the snackbar when one is showing, which left screens stuck
  /// open after an error toast.
  static void pop<T>([T? result]) {
    final navigator = Get.key.currentState;
    if (navigator != null && navigator.canPop()) navigator.pop<T>(result);
  }

  /// Pops every route above the main shell (flow screens, dialogs, sheets).
  static void popToMain() {
    Get.key.currentState?.popUntil(
        (route) => route.isFirst || route.settings.name == AppRoutes.main);
  }

  /// Closes [route] if it's on top (e.g. the request screen), never more.
  static void popIfTop(String route) {
    if (topRoute != route) return;
    final navigator = Get.key.currentState;
    // A dialog or sheet above it goes first.
    navigator?.popUntil((r) => r is PageRoute || r.isFirst);
    if (topRoute == route && (navigator?.canPop() ?? false)) navigator!.pop();
  }

  static Future<void> toSignIn() => offAllNamed(AppRoutes.signIn);

  static Future<void> toMain() => offAllNamed(AppRoutes.main);

  /// Sends the rider wherever their account is: an unfinished application
  /// resumes at its first incomplete step; a submitted one waits on review.
  /// Routes a signed-in rider to where their application stands — the same
  /// rules onboarding uses (rejected → review screen with the reason; else the
  /// first step still needing work, including rejected documents).
  static Future<void> routeForProfile(RiderProfile profile) =>
      OnboardingFlow.resume(profile);

  static Future<void> toVehicle() => toNamed(AppRoutes.vehicle);
  static Future<void> toDocuments() => toNamed(AppRoutes.documents);
  static Future<void> toPayout() => toNamed(AppRoutes.payout);
  static Future<void> toUnderReview() => offAllNamed(AppRoutes.underReview);

  /// Shows the request in `RiderState.focused`. A request already on screen
  /// is closed first, so the new one gets a fresh controller and countdown.
  static Future<void> toIncomingRequest() async {
    if (isInStack(AppRoutes.incomingRequest)) {
      final navigator = Get.key.currentState;
      navigator?.popUntil((route) =>
          route.isFirst || route.settings.name != AppRoutes.incomingRequest);
    }
    await _settle(AppRoutes.incomingRequest);
    if (topRoute == AppRoutes.incomingRequest) return;
    Get.toNamed(AppRoutes.incomingRequest);
  }

  /// Opens the trip screen for `RiderState.focused`; from the incoming
  /// request it replaces that screen.
  static Future<void> toDeliveryFlow() => topRoute == AppRoutes.incomingRequest
      ? offNamed(AppRoutes.deliveryFlow)
      : toNamed(AppRoutes.deliveryFlow);
  static Future<void> toProofOfDelivery() => toNamed(AppRoutes.proofOfDelivery);
  static Future<void> toBatchRoute() => toNamed(AppRoutes.batchRoute);
  static Future<void> toCashLedger() => toNamed(AppRoutes.cashLedger);
  static Future<void> toLanguage() => toNamed(AppRoutes.language);
  static Future<void> toAppearance() => toNamed(AppRoutes.appearance);
  static Future<void> toRiderChat() => toNamed(AppRoutes.riderChat);
  static Future<void> toRiderPayouts() => toNamed(AppRoutes.riderPayouts);
  static Future<void> toSupportTickets() => toNamed(AppRoutes.supportTickets);
  static Future<void> toInbox() => toNamed(AppRoutes.riderInbox);

  /// One support ticket's conversation (Help, or a `ticket` push). Another
  /// ticket's screen already in the stack is replaced, not returned to.
  static Future<void> toSupportTicket(int id) =>
      toNamedWith(AppRoutes.supportTicket, id);

  /// Like [toNamed] for a route whose screen depends on its [arguments]
  /// (one ticket, one job): already showing those arguments → nothing to
  /// do, or pop back to it; showing other arguments → that screen (and
  /// anything above it) closes and a fresh one opens with these.
  static Future<void> toNamedWith(String route, Object arguments) async {
    final existing = _lastWhere(
        observer._routes, (r) => r is PageRoute && r.settings.name == route);
    if (existing != null) {
      if (existing.settings.arguments == arguments) {
        if (topRoute != route) _popTo(route);
        return;
      }
      final navigator = Get.key.currentState;
      navigator?.popUntil((r) =>
          r.isFirst ||
          !observer._routes.contains(existing) ||
          observer._routes.indexOf(r) < observer._routes.indexOf(existing));
    }
    await _settle(route);
    Get.toNamed(route, arguments: arguments, preventDuplicates: false);
  }

  static void _popTo(String route) {
    Get.key.currentState
        ?.popUntil((r) => r.isFirst || r.settings.name == route);
  }

  static void _removeBelow(String route) {
    final navigator = Get.key.currentState;
    final target =
        _lastWhere(observer._routes, (r) => r.settings.name == route);
    if (navigator == null || target == null) return;
    while (true) {
      final index = observer._routes.indexOf(target);
      if (index <= 0) break;
      navigator.removeRouteBelow(target);
      // removeRouteBelow reports through didRemove; bail out if it didn't.
      if (observer._routes.indexOf(target) == index) break;
    }
  }

  /// Waits (bounded) for a just-popped [route]'s controller to be deleted.
  static Future<void> _settle(String route) async {
    for (var i = 0;
        i < 40 && !isInStack(route) && routeControllerRegistered(route);
        i++) {
      await Future<void>.delayed(const Duration(milliseconds: 50));
    }
  }

  static void _notifyMainShown() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      for (final listener in List<VoidCallback>.from(_mainShownListeners)) {
        listener();
      }
    });
  }
}

/// Mirrors the navigator's stack so [AppNav] can tell what's on it.
class AppNavObserver extends NavigatorObserver {
  AppNavObserver._();

  final List<Route<dynamic>> _routes = [];

  List<String> get _names => [
        for (final route in _routes)
          if (route.settings.name != null) route.settings.name!,
      ];

  String? get _topName =>
      _lastWhere(_routes, (r) => r is PageRoute)?.settings.name;

  void _changed(String? topBefore) {
    final top = _topName;
    if (top == AppRoutes.main && topBefore != AppRoutes.main) {
      AppNav._notifyMainShown();
    }
  }

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    final before = _topName;
    _routes.add(route);
    _changed(before);
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    final before = _topName;
    _routes.remove(route);
    _changed(before);
  }

  @override
  void didRemove(Route<dynamic> route, Route<dynamic>? previousRoute) {
    final before = _topName;
    _routes.remove(route);
    _changed(before);
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    final before = _topName;
    final index = oldRoute == null ? -1 : _routes.indexOf(oldRoute);
    if (newRoute != null) {
      if (index >= 0) {
        _routes[index] = newRoute;
      } else {
        _routes.add(newRoute);
      }
    } else if (index >= 0) {
      _routes.removeAt(index);
    }
    _changed(before);
  }
}

T? _lastWhere<T>(List<T> items, bool Function(T) test) {
  for (var i = items.length - 1; i >= 0; i--) {
    if (test(items[i])) return items[i];
  }
  return null;
}
