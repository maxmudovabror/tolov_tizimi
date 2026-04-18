import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../features/auth/presentation/pages/login_screen.dart';
import '../../features/auth/presentation/pages/register_screen.dart';
import '../../features/home/presentation/pages/dashboard_screen.dart';
import '../../features/home/presentation/pages/main_wrapper.dart';
import '../../features/home/presentation/pages/monitoring_screen.dart';
import '../../features/home/presentation/pages/cards_screen.dart';
import '../../features/profile/presentation/pages/profile_screen.dart';
import '../../features/payments/presentation/pages/payment_catalog_screen.dart';
import '../../features/payments/presentation/pages/utility_payments_screen.dart';
import '../../features/payments/presentation/pages/payment_input_screen.dart';

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>();

final GoRouter appRouter = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: '/',
  routes: [
    // Auth Routes
    GoRoute(
      path: '/',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/register',
      builder: (context, state) => const RegisterScreen(),
    ),
    
    // Main App Shell
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return MainWrapper(navigationShell: navigationShell);
      },
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/home',
              builder: (context, state) => const DashboardScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/monitoring',
              builder: (context, state) => const MonitoringScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/cards',
              builder: (context, state) => const CardsScreen(),
              routes: [
                GoRoute(
                  path: 'add',
                  builder: (context, state) => const Scaffold(body: Center(child: Text('Yangi karta qo\'shish'))),
                ),
              ],
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/profile',
              builder: (context, state) => const ProfileScreen(),
            ),
          ],
        ),
      ],
    ),

    // Secondary Routes (outside shell or pushed over shell)
    GoRoute(
      parentNavigatorKey: _rootNavigatorKey,
      path: '/payments',
      builder: (context, state) => const PaymentCatalogScreen(),
      routes: [
        GoRoute(
          path: 'category/:id',
          builder: (context, state) {
            final id = state.pathParameters['id']!;
            final name = state.extra as String? ?? 'To\'lov';
            return UtilityPaymentsScreen(categoryId: id, categoryName: name);
          },
        ),
        GoRoute(
          path: 'input/:serviceId',
          builder: (context, state) {
            final serviceId = state.pathParameters['serviceId']!;
            final serviceName = state.extra as String? ?? 'To\'lov';
            return PaymentInputScreen(serviceId: serviceId, serviceName: serviceName);
          },
        ),
      ],
    ),
  ],
);
