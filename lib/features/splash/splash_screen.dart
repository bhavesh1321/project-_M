// lib/features/splash/splash_screen.dart
// ─────────────────────────────────────────────────────────────
// First screen shown on cold launch.
// Waits for Firebase to emit an auth state, then routes to
// /login (unauthenticated) or /home (authenticated).
// Shows a Lottie animation with the app logo.
// ─────────────────────────────────────────────────────────────

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:virtual_joystick/core/constants/app_constants.dart';
import 'package:virtual_joystick/core/providers/auth_provider.dart';
import 'package:virtual_joystick/core/router/app_router.dart';
import 'package:virtual_joystick/core/theme/app_colors.dart';
import 'package:virtual_joystick/core/theme/app_text_styles.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double>   _fadeAnim;
  late final Animation<double>   _scaleAnim;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    _fadeAnim = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: const Interval(0.0, 0.6, curve: Curves.easeOut)),
    );

    _scaleAnim = Tween<double>(begin: 0.75, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: const Interval(0.0, 0.7, curve: Curves.elasticOut)),
    );

    _controller.forward();

    // Navigate after splash duration — GoRouter redirect handles the actual
    // destination based on auth state.
    Future.delayed(AppConstants.splashDuration, () {
      if (!mounted) return;
      final user = ref.read(currentUserProvider);
      context.go(user != null ? AppRoutes.home : AppRoutes.login);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgDark,
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.bgGradient),
        child: Center(
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, _) {
              return FadeTransition(
                opacity: _fadeAnim,
                child: ScaleTransition(
                  scale: _scaleAnim,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // ── Logo icon ─────────────────────────────────
                      Container(
                        width: 96,
                        height: 96,
                        decoration: BoxDecoration(
                          gradient: AppColors.primaryGradient,
                          borderRadius: BorderRadius.circular(24),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.primary.withValues(alpha: 0.4),
                              blurRadius: 32,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.gamepad_rounded,
                          color: Colors.white,
                          size: 52,
                        ),
                      ),

                      const SizedBox(height: 24),

                      // ── App name ──────────────────────────────────
                      Text(
                        AppConstants.appName,
                        style: AppTextStyles.displayMd,
                      ),

                      const SizedBox(height: 8),

                      Text(
                        AppConstants.appTagline,
                        style: AppTextStyles.bodyMd.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),

                      const SizedBox(height: 64),

                      // ── Loading indicator ─────────────────────────
                      SizedBox(
                        width: 32,
                        height: 32,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.5,
                          color: AppColors.primary.withValues(alpha: 0.7),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
