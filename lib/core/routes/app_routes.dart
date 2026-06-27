import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:vanajeevan/presentation/screens/splash/splash_screen.dart';
import 'package:vanajeevan/presentation/screens/login/login_screen.dart';
import 'package:vanajeevan/presentation/screens/onboarding/onboarding_screen.dart';
import 'package:vanajeevan/presentation/screens/home/home_screen.dart';
import 'package:vanajeevan/presentation/screens/tree_identification/tree_identification_screen.dart';
import 'package:vanajeevan/presentation/screens/analysis_result/analysis_result_screen.dart';
import 'package:vanajeevan/presentation/screens/environmental_impact/environmental_impact_screen.dart';
import 'package:vanajeevan/presentation/screens/plantation_recommendation/plantation_recommendation_screen.dart';
import 'package:vanajeevan/presentation/screens/map_explorer/map_explorer_screen.dart';
import 'package:vanajeevan/presentation/screens/history/history_screen.dart';
import 'package:vanajeevan/presentation/screens/profile/profile_screen.dart';
import 'package:vanajeevan/presentation/widgets/common/bottom_nav_shell.dart';

class AppRoutes {
  static int _getNavIndex(String location) {
    if (location.startsWith('/home')) return 0;
    if (location.startsWith('/map')) return 1;
    if (location.startsWith('/history')) return 3;
    if (location.startsWith('/profile')) return 4;
    return 0;
  }

  static final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: [
      // Auth flow (no bottom nav)
      GoRoute(
        path: '/',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),

      // Main app with bottom nav shell
      ShellRoute(
        builder: (context, state, child) {
          return BottomNavShell(
            currentIndex: _getNavIndex(state.uri.toString()),
            child: child,
          );
        },
        routes: [
          GoRoute(
            path: '/home',
            builder: (context, state) => const HomeScreen(),
          ),
          GoRoute(
            path: '/map',
            builder: (context, state) => const MapExplorerScreen(),
          ),
          GoRoute(
            path: '/history',
            builder: (context, state) => const HistoryScreen(),
          ),
          GoRoute(
            path: '/profile',
            builder: (context, state) => const ProfileScreen(),
          ),
        ],
      ),

      // Screens without bottom nav (pushed on top)
      GoRoute(
        path: '/identify',
        builder: (context, state) => const TreeIdentificationScreen(),
      ),
      GoRoute(
        path: '/analysis',
        builder: (context, state) => const AnalysisResultScreen(),
      ),
      GoRoute(
        path: '/impact',
        builder: (context, state) => const EnvironmentalImpactScreen(),
      ),
      GoRoute(
        path: '/plantation',
        builder: (context, state) => const PlantationRecommendationScreen(),
      ),
    ],
  );
}
