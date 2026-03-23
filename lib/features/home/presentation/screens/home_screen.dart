// lib/features/home/presentation/screens/home_screen.dart
// ─────────────────────────────────────────────────────────────
// ✅ ALL imports use package: syntax — never break regardless
//    of which folder this file is copied into.
//
// ⚠️  This file MUST live at:
//    lib/features/home/presentation/screens/home_screen.dart
//
// If VS Code shows it in lib/notifier/... → move/copy it to
// the correct path and delete the one in lib/notifier/.
// ─────────────────────────────────────────────────────────────

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

// Core — always package: imports, never relative
import 'package:virtual_joystick/core/constants/app_constants.dart';
import 'package:virtual_joystick/core/providers/auth_provider.dart';
import 'package:virtual_joystick/core/router/app_router.dart';
import 'package:virtual_joystick/core/theme/app_colors.dart';
import 'package:virtual_joystick/core/theme/app_text_styles.dart';

// Models
import 'package:virtual_joystick/models/joystick_config.dart';

// Feature imports
import 'package:virtual_joystick/features/auth/presentation/controllers/auth_controller.dart';
import 'package:virtual_joystick/features/home/providers/joystick_list_provider.dart';
import 'package:virtual_joystick/features/home/presentation/widgets/joystick_card.dart';
import 'package:virtual_joystick/features/home/presentation/widgets/joystick_empty_state.dart';
import 'package:virtual_joystick/features/home/presentation/widgets/joystick_shimmer_grid.dart';
import 'package:virtual_joystick/repositories/joystick_repository.dart';

// ─────────────────────────────────────────────────────────────
class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  JoystickConfig? _lastDeleted;

  @override
  Widget build(BuildContext context) {
    final user           = ref.watch(currentUserProvider);
    final joysticksAsync = ref.watch(joystickListProvider);
    final count          = ref.watch(joystickCountProvider);
    final isAtLimit      = count >= AppConstants.freeJoystickLimit;

    // Show error snackbar on delete failure
    ref.listen<AsyncValue<void>>(deleteJoystickProvider, (_, next) {
      if (next.hasError) {
        _showSnackBar('Delete failed. Please try again.', isError: true);
      }
    });

    return Scaffold(
      backgroundColor: AppColors.bgDark,

      // ── AppBar ──────────────────────────────────────────────
      appBar: AppBar(
        backgroundColor: AppColors.bgDark,
        elevation: 0,
        title: Row(
          children: [
            Container(
              width: 28, height: 28,
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(7),
              ),
              child: const Icon(
                Icons.gamepad_rounded, size: 16, color: Colors.white),
            ),
            const SizedBox(width: 10),
            const Text('VirtoStick'),
          ],
        ),
        actions: [
          // Joystick count badge
          if (count > 0)
            Padding(
              padding: const EdgeInsets.only(right: 4),
              child: Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                        color: AppColors.primary.withValues(alpha: 0.3)),
                  ),
                  child: Text(
                    '$count joystick${count == 1 ? '' : 's'}',
                    style: AppTextStyles.labelSm
                        .copyWith(color: AppColors.primaryLight),
                  ),
                ),
              ),
            ),
          // User avatar
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: _UserAvatarButton(
              photoUrl:    user?.photoURL,
              displayName: user?.displayName,
              email:       user?.email,
              onSignOut: () async {
                await ref
                    .read(authControllerProvider.notifier)
                    .signOut();
                if (context.mounted) context.go(AppRoutes.login);
              },
            ),
          ),
        ],
      ),

      // ── Body ────────────────────────────────────────────────
      body: joysticksAsync.when(
        loading: () => const JoystickShimmerGrid(),
        error:   (err, _) => _ErrorState(message: err.toString()),
        data: (joysticks) {
          if (joysticks.isEmpty) return const JoystickEmptyState();
          return RefreshIndicator(
            onRefresh: () async => ref.invalidate(joystickListProvider),
            color:           AppColors.primary,
            backgroundColor: AppColors.bgCard,
            child: _JoystickGrid(
              joysticks: joysticks,
              onDelete:  _handleDelete,
              onTap:     _handleTap,
            ),
          );
        },
      ),

      // ── FAB ─────────────────────────────────────────────────
      floatingActionButton: _AddFab(
        isAtLimit: isAtLimit,
        onPressed: () => context.push(AppRoutes.newJoy),
      ),
    );
  }

  // ── Handlers ────────────────────────────────────────────────
  void _handleTap(JoystickConfig config) =>
      context.push(AppRoutes.connect(config.id));

  Future<void> _handleDelete(JoystickConfig config) async {
    _lastDeleted = config;
    await ref.read(deleteJoystickProvider.notifier).delete(config.id);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('"${config.name}" deleted'),
        action: SnackBarAction(label: 'UNDO', onPressed: _undoDelete),
        duration: const Duration(seconds: 4),
      ),
    );
  }

  Future<void> _undoDelete() async {
    final c = _lastDeleted;
    if (c == null) return;
    await ref.read(joystickRepositoryProvider).update(c);
    _showSnackBar('"${c.name}" restored ✓');
  }

  void _showSnackBar(String msg, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(msg),
      backgroundColor: isError ? AppColors.error : null,
    ));
  }
}

// ─────────────────────────────────────────────────────────────
// Joystick grid
// ─────────────────────────────────────────────────────────────
class _JoystickGrid extends StatelessWidget {
  const _JoystickGrid({
    required this.joysticks,
    required this.onDelete,
    required this.onTap,
  });

  final List<JoystickConfig>          joysticks;
  final void Function(JoystickConfig) onDelete;
  final void Function(JoystickConfig) onTap;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 120),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.82,
      ),
      itemCount: joysticks.length,
      itemBuilder: (_, i) {
        final config = joysticks[i];
        return JoystickCard(
          config:   config,
          onTap:    () => onTap(config),
          onDelete: () => onDelete(config),
        );
      },
    );
  }
}

// ─────────────────────────────────────────────────────────────
// Error state
// ─────────────────────────────────────────────────────────────
class _ErrorState extends StatelessWidget {
  const _ErrorState({required this.message});
  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.cloud_off_rounded,
                size: 48, color: AppColors.textMuted),
            const SizedBox(height: 16),
            const Text('Could not load joysticks',
                style: AppTextStyles.h4),
            const SizedBox(height: 8),
            Text(message,
                style: AppTextStyles.caption,
                textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// User avatar button
// ─────────────────────────────────────────────────────────────
class _UserAvatarButton extends StatelessWidget {
  const _UserAvatarButton({
    required this.photoUrl,
    required this.displayName,
    required this.email,
    required this.onSignOut,
  });

  final String?      photoUrl;
  final String?      displayName;
  final String?      email;
  final VoidCallback onSignOut;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => showModalBottomSheet(
        context: context,
        backgroundColor: AppColors.bgSheet,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        builder: (_) => _ProfileSheet(
          photoUrl:    photoUrl,
          displayName: displayName,
          email:       email,
          onSignOut:   onSignOut,
        ),
      ),
      child: CircleAvatar(
        radius: AppConstants.avatarRadius,
        backgroundColor: AppColors.primary.withValues(alpha: 0.2),
        backgroundImage:
            photoUrl != null ? NetworkImage(photoUrl!) : null,
        child: photoUrl == null
            ? Text(
                (displayName ?? 'U').substring(0, 1).toUpperCase(),
                style: AppTextStyles.labelMd.copyWith(
                  color: AppColors.primaryLight,
                  fontWeight: FontWeight.w700,
                ),
              )
            : null,
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// Profile bottom sheet
// ─────────────────────────────────────────────────────────────
class _ProfileSheet extends StatelessWidget {
  const _ProfileSheet({
    required this.photoUrl,
    required this.displayName,
    required this.email,
    required this.onSignOut,
  });

  final String?      photoUrl;
  final String?      displayName;
  final String?      email;
  final VoidCallback onSignOut;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Drag handle
            Container(
              width: 40, height: 4,
              decoration: BoxDecoration(
                color: AppColors.border,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 24),

            // Avatar
            CircleAvatar(
              radius: 36,
              backgroundColor: AppColors.primary.withValues(alpha: 0.2),
              backgroundImage: photoUrl != null
                  ? NetworkImage(photoUrl!)
                  : null,
              child: photoUrl == null
                  ? Text(
                      (displayName ?? 'U').substring(0, 1).toUpperCase(),
                      style: AppTextStyles.h2
                          .copyWith(color: AppColors.primaryLight),
                    )
                  : null,
            ),
            const SizedBox(height: 12),

            Text(displayName ?? '', style: AppTextStyles.h3),
            const SizedBox(height: 4),
            Text(
              email ?? '',
              style: AppTextStyles.bodyMd
                  .copyWith(color: AppColors.textSecondary),
            ),
            const SizedBox(height: 8),

            // Tier badge
            Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                'Free tier — 2 joysticks max',
                style: AppTextStyles.labelSm
                    .copyWith(color: AppColors.primaryLight),
              ),
            ),

            const SizedBox(height: 24),
            const Divider(color: AppColors.border),
            const SizedBox(height: 12),

            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () {
                  Navigator.pop(context);
                  onSignOut();
                },
                icon: const Icon(Icons.logout_rounded,
                    color: AppColors.error, size: 18),
                label: const Text('Sign out',
                    style: TextStyle(color: AppColors.error)),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: AppColors.error),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// FAB with free-tier limit enforcement
// ─────────────────────────────────────────────────────────────
class _AddFab extends StatelessWidget {
  const _AddFab({
    required this.isAtLimit,
    required this.onPressed,
  });

  final bool         isAtLimit;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        if (isAtLimit)
          Container(
            margin: const EdgeInsets.only(bottom: 8, right: 4),
            padding: const EdgeInsets.symmetric(
                horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: AppColors.warning.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                  color: AppColors.warning.withValues(alpha: 0.4)),
            ),
            child: Text(
              'Free limit reached',
              style:
                  AppTextStyles.labelSm.copyWith(color: AppColors.warning),
            ),
          ),
        FloatingActionButton.extended(
          onPressed: isAtLimit ? () => _showUpgrade(context) : onPressed,
          backgroundColor:
              isAtLimit ? AppColors.bgCardLight : AppColors.primary,
          icon: Icon(
            isAtLimit ? Icons.lock_rounded : Icons.add_rounded,
            color: isAtLimit ? AppColors.textMuted : Colors.white,
          ),
          label: Text(
            'New Joystick',
            style: AppTextStyles.buttonMd.copyWith(
              color: isAtLimit ? AppColors.textMuted : Colors.white,
            ),
          ),
        ),
      ],
    );
  }

  void _showUpgrade(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Upgrade to Pro'),
        content: const Text(
          'Free tier allows 2 joystick profiles.\n\n'
          'Upgrade to Pro for unlimited joysticks, '
          'BLE + Wi-Fi support, and no ads.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Not now'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Upgrade — ₹299/mo'),
          ),
        ],
      ),
    );
  }
}
