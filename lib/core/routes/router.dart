import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
// แนะนำ: จัดระเบียบ import ให้เข้าที่ตาม features structure ที่เราคุยกัน

import '../../features/home/presentation/screens/home_screen.dart';

import '../../features/main/presentation/screens/main_screen.dart';
import '../../features/profile/presentation/screens/profile_screen.dart' show ProfileScreen;
import '../../features/vitamins/presentation/screens/vitamins_screen.dart';
import 'app_routes.dart';

// สร้าง GlobalKey เพื่อจัดการ Navigator
final _rootNavigatorKey = GlobalKey<NavigatorState>();

final GoRouter router = GoRouter(
  initialLocation: AppRoutes.home,
  navigatorKey: _rootNavigatorKey,
  routes: [
    // แก้ไขจาก ShellRoute เป็น StatefulShellRoute เพื่อรองรับการจัดการ State ของแต่ละ Tab
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        // ส่ง navigationShell ไปให้ MainScreen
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
        // Branch 2: Vitamins
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.vitamins,
              name: 'Vitamins',
              builder: (context, state) => const VitaminsScreen(),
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