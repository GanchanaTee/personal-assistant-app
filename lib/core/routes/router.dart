import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:personal_assistant_app/core/routes/app_routes.dart';
import 'package:personal_assistant_app/features/health/presentation/screens/add_vitamin_screen.dart';
import 'package:personal_assistant_app/features/health/presentation/screens/health_screen.dart';
import 'package:personal_assistant_app/features/health/presentation/screens/vitamins_screen.dart';
import 'package:personal_assistant_app/features/home/presentation/screens/home_screen.dart';
import 'package:personal_assistant_app/features/main/presentation/screens/main_screen.dart';
import 'package:personal_assistant_app/features/profile/presentation/screens/profile_screen.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();

final GoRouter router = GoRouter(
  initialLocation: AppRoutes.home,
  navigatorKey: _rootNavigatorKey,
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return MainScreen(navigationShell: navigationShell);
      },
      branches: [
        // Branch 1: Home
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.home,
              name: 'Home',
              builder: (context, state) => const HomeScreen(),
            ),
          ],
        ),
        // Branch 2: Health
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.health,
              name: 'Health',
              builder: (context, state) => const HealthScreen(),
              routes: [
                GoRoute(
                  path: HealthRoutes.vitamins,
                  name: 'Vitamins',
                  parentNavigatorKey: _rootNavigatorKey,
                  builder: (context, state) => const VitaminsScreen(),
                  routes: [
                    GoRoute(
                      path: HealthRoutes.addVitamin,
                      name: 'AddVitamin',
                      parentNavigatorKey: _rootNavigatorKey,
                      builder: (context, state) => const AddVitaminScreen(),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
        // Branch 3: Profile
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.profile,
              name: 'Profile',
              builder: (context, state) => const ProfileScreen(),
            ),
          ],
        ),
      ],
    ),
  ],
);
