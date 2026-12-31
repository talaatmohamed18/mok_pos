import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mok_pos/pages/employee_login_screen.dart';
import 'package:mok_pos/pages/favourite_tab.dart';
import 'package:mok_pos/pages/home_screen.dart';
import 'package:mok_pos/pages/manual_input_tab.dart';
import 'package:mok_pos/pages/owner_signup_screen.dart';

import '../../pages/hello_screen.dart';
import '../../pages/login_screen.dart';
import '../../pages/owner_login_screen.dart';

class AppRouter {
  // AppRouter._();

  static const String hello = '/';
  static const String loginRole = '/loginRoleScreen';
  static const String loginOwner = '/ownerLoginScreen';
  static const String loginEmployee = '/employeeLoginScreen';
  static const String signupOwner = '/ownerSignupScreen';
  static const String home = '/newOrderScreen';
  static const String favouriteTab = '/cashierFavouriteTab';
  static const String manualInputTab = '/cashierManualInputTab';
}

final GoRouter appRouter = GoRouter(
  initialLocation: AppRouter.home,
  routes: <RouteBase>[
    GoRoute(
      path: AppRouter.hello,
      builder: (BuildContext context, GoRouterState state) {
        return const HelloScreen();
      },
    ),
    GoRoute(
      path: AppRouter.loginRole,
      builder: (context, state) => const LoginRoleScreen(),
    ),
    GoRoute(
      path: AppRouter.loginOwner,
      builder: (context, state) => const OwnerLoginScreen(),
    ),
    GoRoute(
      path: AppRouter.loginEmployee,
      builder: (context, state) => const EmployeeLoginScreen(),
    ),
    GoRoute(
      path: AppRouter.signupOwner,
      builder: (context, state) => const SignUpOwnerScreen(),
    ),
    GoRoute(
      path: AppRouter.home,
      builder: (context, state) => const HomeAfterLoginScreen(),
    ),
    GoRoute(
      path: AppRouter.favouriteTab,
      builder: (context, state) => const CashierFavoritesScreen(),
    ),
    GoRoute(
      path: AppRouter.manualInputTab,
      builder: (context, state) => const CashierManualInputScreen(),
    ),
  ],
);
