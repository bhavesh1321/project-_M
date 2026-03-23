// lib/features/home/presentation/widgets/joystick_shimmer_grid.dart
// ─────────────────────────────────────────────────────────────
// Skeleton loading state shown while Firestore stream loads.
// Uses the shimmer package for the animated shimmer effect.
// ─────────────────────────────────────────────────────────────

import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:virtual_joystick/core/theme/app_colors.dart';

class JoystickShimmerGrid extends StatelessWidget {
  const JoystickShimmerGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColors.bgCard,
      highlightColor: AppColors.bgCardLight,
      child: GridView.builder(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.82,
        ),
        itemCount: 6, // show 6 placeholder cards
        itemBuilder: (context, index) => const _ShimmerCard(),
      ),
    );
  }
}

class _ShimmerCard extends StatelessWidget {
  const _ShimmerCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.bgCard,
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Icon + badge row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [_box(40, 40, radius: 10), _box(44, 20, radius: 6)],
          ),
          const SizedBox(height: 14),
          // Title
          _box(double.infinity, 14, radius: 4),
          const SizedBox(height: 8),
          // Subtitle
          _box(80, 10, radius: 4),
          const Spacer(),
          // Feature chips
          Row(
            children: [
              _box(48, 18, radius: 4),
              const SizedBox(width: 6),
              _box(44, 18, radius: 4),
            ],
          ),
          const SizedBox(height: 10),
          // Footer
          _box(double.infinity, 10, radius: 4),
        ],
      ),
    );
  }

  Widget _box(double w, double h, {double radius = 4}) {
    return Container(
      width: w,
      height: h,
      decoration: BoxDecoration(
        color: AppColors.bgCardLight,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }
}
