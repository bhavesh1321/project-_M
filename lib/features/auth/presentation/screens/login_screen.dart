// lib/features/auth/presentation/screens/login_screen.dart
// ─────────────────────────────────────────────────────────────
// Login screen with Google Sign-In.
// On success → GoRouter redirect sends user to /home.
// On failure → snackbar with error message.
// ─────────────────────────────────────────────────────────────

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:virtual_joystick/core/theme/app_colors.dart';
import 'package:virtual_joystick/core/theme/app_text_styles.dart';
import 'package:virtual_joystick/core/constants/app_constants.dart';
import 'package:virtual_joystick/features/auth/presentation/controllers/auth_controller.dart';

class LoginScreen extends ConsumerWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watch auth controller state for loading / error
    final authState = ref.watch(authControllerProvider);

    // Show error snackbar if sign-in failed
    ref.listen(authControllerProvider, (_, next) {
      if (next.hasError) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(next.error.toString()),
            backgroundColor: AppColors.error,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    });

    return Scaffold(
      backgroundColor: AppColors.bgDark,
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.bgGradient),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppConstants.pagePadding),
            child: Column(
              children: [
                const Spacer(flex: 2),

                // ── Logo & branding ───────────────────────────
                _LogoBrand(),

                const Spacer(flex: 2),

                // ── Feature highlights ────────────────────────
                _FeatureList(),

                const Spacer(flex: 3),

                // ── Sign-in button ────────────────────────────
                _GoogleSignInButton(
                  isLoading: authState.isLoading,
                  onPressed: () =>
                      ref.read(authControllerProvider.notifier).signInWithGoogle(),
                ),

                const SizedBox(height: 16),

                // ── Terms note ────────────────────────────────
                Text(
                  'By signing in you agree to our Terms & Privacy Policy',
                  style: AppTextStyles.caption,
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 32),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ── Logo + Brand ──────────────────────────────────────────────
class _LogoBrand extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 88,
          height: 88,
          decoration: BoxDecoration(
            gradient: AppColors.primaryGradient,
            borderRadius: BorderRadius.circular(22),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withValues(alpha: 0.45),
                blurRadius: 40,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: const Icon(Icons.gamepad_rounded, color: Colors.white, size: 48),
        ),
        const SizedBox(height: 20),
        Text(AppConstants.appName, style: AppTextStyles.displayMd),
        const SizedBox(height: 6),
        Text(
          AppConstants.appTagline,
          style: AppTextStyles.bodyMd.copyWith(color: AppColors.textSecondary),
        ),
      ],
    );
  }
}

// ── Feature List ─────────────────────────────────────────────
class _FeatureList extends StatelessWidget {
  static const _features = [
    (Icons.bluetooth_rounded,      'Connect via Bluetooth or Wi-Fi'),
    (Icons.auto_fix_high_rounded,  'Auto-generates your joystick layout'),
    (Icons.cloud_done_rounded,     'Saved to your account, forever'),
    (Icons.speed_rounded,          'Real-time 50 Hz control'),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: _features.map((f) => _FeatureTile(icon: f.$1, text: f.$2)).toList(),
    );
  }
}

class _FeatureTile extends StatelessWidget {
  const _FeatureTile({required this.icon, required this.text});
  final IconData icon;
  final String   text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: AppColors.primaryLight, size: 18),
          ),
          const SizedBox(width: 14),
          Text(text, style: AppTextStyles.bodyMd),
        ],
      ),
    );
  }
}

// ── Google Sign-In Button ─────────────────────────────────────
class _GoogleSignInButton extends StatelessWidget {
  const _GoogleSignInButton({
    required this.isLoading,
    required this.onPressed,
  });
  final bool     isLoading;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: OutlinedButton(
        onPressed: isLoading ? null : onPressed,
        style: OutlinedButton.styleFrom(
          side: const BorderSide(color: AppColors.borderLight, width: 1.5),
          backgroundColor: AppColors.bgCard,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppConstants.buttonRadius),
          ),
        ),
        child: isLoading
            ? const SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(strokeWidth: 2.5),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Google 'G' logo SVG — use flutter_svg in real build
                  Container(
                    width: 22,
                    height: 22,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                    ),
                    child: const Center(
                      child: Text(
                        'G',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 13,
                          color: Color(0xFF4285F4),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Text(
                    'Continue with Google',
                    style: AppTextStyles.buttonMd,
                  ),
                ],
              ),
      ),
    );
  }
}
