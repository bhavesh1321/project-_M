// lib/core/router/app_router.dart
// ─────────────────────────────────────────────────────────────
// VirtoStick — GoRouter declarative navigation.
//
// Route hierarchy:
//   /splash
//   /login
//   /home
//   /joystick/new          ← Multi-step wizard
//   /joystick/:id/connect  ← Connection + board analysis
//   /joystick/:id/operate  ← Full-screen operator
//
// Auth guard: unauthenticated users are always redirected to /login.
// ─────────────────────────────────────────────────────────────

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:virtual_joystick/features/auth/presentation/screens/login_screen.dart';
import 'package:virtual_joystick/features/home/presentation/screens/home_screen.dart';
import 'package:virtual_joystick/features/splash/splash_screen.dart';

// Placeholder screens — will be replaced in later sprints
import 'package:virtual_joystick/features/creator/presentation/screens/creator_screen.dart';
import 'package:virtual_joystick/features/connector/presentation/screens/connector_screen.dart';
import 'package:virtual_joystick/features/operator/presentation/screens/operator_screen.dart';

import 'package:virtual_joystick/core/providers/auth_provider.dart';
import 'package:virtual_joystick/main.dart'; // To access analyticsObserver

part 'app_router.g.dart';

// ── Named route constants (use these everywhere, never raw strings) ──
abstract final class AppRoutes {
  static const String splash = '/';
  static const String login = '/login';
  static const String home = '/home';
  static const String newJoy = '/joystick/new';

  static String connect(String id) => '/joystick/$id/connect';
  static String operate(String id) => '/joystick/$id/operate';
}

// ── Router provider (auto-refreshes on auth state change) ──────────
@riverpod
GoRouter appRouter(Ref ref) {
  // Listen to auth state — GoRouter will re-evaluate redirects automatically
  final authState = ref.watch(authStateChangesProvider);

  return GoRouter(
    initialLocation: AppRoutes.splash,
    debugLogDiagnostics: true, // ← disable for production
    observers: [analyticsObserver],

    // ── Auth redirect guard ────────────────────────────────────
    redirect: (context, state) {
      final isLoggedIn = authState.valueOrNull != null;
      final goingToLogin = state.matchedLocation == AppRoutes.login;
      final goingToSplash = state.matchedLocation == AppRoutes.splash;

      // Still loading Firebase — stay on splash
      if (authState.isLoading) return null;

      // Not logged in and not going to login → redirect to login
      if (!isLoggedIn && !goingToLogin && !goingToSplash) {
        return AppRoutes.login;
      }

      // Already logged in and going to login → redirect to home
      if (isLoggedIn && goingToLogin) {
        return AppRoutes.home;
      }

      return null; // no redirect needed
    },

    // ── Page transitions ──────────────────────────────────────
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        pageBuilder: (context, state) => _fadeTransition(
          state: state,
          child: const SplashScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutes.login,
        pageBuilder: (context, state) => _slideTransition(
          state: state,
          child: const LoginScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutes.home,
        pageBuilder: (context, state) => _fadeTransition(
          state: state,
          child: const HomeScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutes.newJoy,
        pageBuilder: (context, state) => _slideTransition(
          state: state,
          child: const CreatorScreen(),
        ),
      ),
      GoRoute(
        path: '/joystick/:id/connect',
        pageBuilder: (context, state) {
          final id = state.pathParameters['id']!;
          return _slideTransition(
            state: state,
            child: ConnectorScreen(joystickId: id),
          );
        },
      ),
      GoRoute(
        path: '/joystick/:id/operate',
        pageBuilder: (context, state) {
          final id = state.pathParameters['id']!;
          // Operator is full-screen — use a custom opaque transition
          return CustomTransitionPage(
            key: state.pageKey,
            child: OperatorScreen(joystickId: id),
            transitionsBuilder: (context, animation, _, child) {
              return FadeTransition(opacity: animation, child: child);
            },
          );
        },
      ),
    ],

    // ── Error page ────────────────────────────────────────────
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline, size: 48, color: Colors.red),
            const SizedBox(height: 12),
            Text('Page not found: ${state.uri}'),
            TextButton(
              onPressed: () => context.go(AppRoutes.home),
              child: const Text('Go Home'),
            ),
          ],
        ),
      ),
    ),
  );
}

// ── Transition helpers ────────────────────────────────────────────
CustomTransitionPage<void> _fadeTransition({
  required GoRouterState state,
  required Widget child,
}) {
  return CustomTransitionPage(
    key: state.pageKey,
    child: child,
    transitionDuration: const Duration(milliseconds: 300),
    transitionsBuilder: (context, animation, _, child) =>
        FadeTransition(opacity: animation, child: child),
  );
}

CustomTransitionPage<void> _slideTransition({
  required GoRouterState state,
  required Widget child,
}) {
  return CustomTransitionPage(
    key: state.pageKey,
    child: child,
    transitionDuration: const Duration(milliseconds: 320),
    transitionsBuilder: (context, animation, _, child) {
      final tween = Tween(
        begin: const Offset(1.0, 0.0),
        end: Offset.zero,
      ).chain(CurveTween(curve: Curves.easeOutCubic));
      return SlideTransition(position: animation.drive(tween), child: child);
    },
  );
}
