// lib/features/home/presentation/widgets/joystick_empty_state.dart
// ─────────────────────────────────────────────────────────────
// Animated empty state shown when the user has no joysticks.
// Uses a pulsing icon animation to draw attention to the FAB.
// ─────────────────────────────────────────────────────────────

import 'package:flutter/material.dart';
import 'package:virtual_joystick/core/theme/app_colors.dart';
import 'package:virtual_joystick/core/theme/app_text_styles.dart';

class JoystickEmptyState extends StatefulWidget {
  const JoystickEmptyState({super.key});

  @override
  State<JoystickEmptyState> createState() => _JoystickEmptyStateState();
}

class _JoystickEmptyStateState extends State<JoystickEmptyState>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double>   _pulse;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat(reverse: true);

    _pulse = Tween<double>(begin: 0.95, end: 1.05).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // ── Pulsing icon ──────────────────────────────────
            ScaleTransition(
              scale: _pulse,
              child: Container(
                width: 110,
                height: 110,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppColors.primary.withValues(alpha: 0.15),
                      AppColors.accent.withValues(alpha: 0.08),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(
                    color: AppColors.primary.withValues(alpha: 0.3),
                    width: 1.5,
                  ),
                ),
                child: Icon(
                  Icons.gamepad_outlined,
                  size: 52,
                  color: AppColors.primary.withValues(alpha: 0.6),
                ),
              ),
            ),
            const SizedBox(height: 28),

            // ── Title ─────────────────────────────────────────
            Text(
              'No joysticks yet',
              style: AppTextStyles.h2.copyWith(color: AppColors.textSecondary),
            ),
            const SizedBox(height: 12),

            // ── Subtitle ──────────────────────────────────────
            Text(
              'Create a virtual joystick, connect it\nto your robot over Bluetooth or Wi-Fi,\nand start controlling it instantly.',
              style: AppTextStyles.bodyMd.copyWith(color: AppColors.textMuted),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),

            // ── Steps ─────────────────────────────────────────
            _StepRow(number: '1', label: 'Tap  + New Joystick  below'),
            const SizedBox(height: 10),
            _StepRow(number: '2', label: 'Describe your robot & board'),
            const SizedBox(height: 10),
            _StepRow(number: '3', label: 'Connect & start operating'),
          ],
        ),
      ),
    );
  }
}

class _StepRow extends StatelessWidget {
  const _StepRow({required this.number, required this.label});
  final String number;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 24, height: 24,
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.2),
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.primary.withValues(alpha: 0.4)),
          ),
          child: Center(
            child: Text(
              number,
              style: AppTextStyles.labelSm.copyWith(
                color: AppColors.primaryLight, fontWeight: FontWeight.w700),
            ),
          ),
        ),
        const SizedBox(width: 10),
        Text(label, style: AppTextStyles.bodyMd.copyWith(color: AppColors.textSecondary)),
      ],
    );
  }
}
