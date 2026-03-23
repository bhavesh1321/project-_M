// lib/features/home/presentation/widgets/joystick_card.dart
// ─────────────────────────────────────────────────────────────
// Joystick card displayed in the home grid.
//
// Visuals:
//   • Gradient card with board-type icon
//   • Connection type badge (BT / BLE / WiFi)
//   • Feature chips (motors, servos, LEDs…)
//   • Last-used relative timestamp
//
// Interactions:
//   • Tap        → open connector / operator
//   • Long press → context menu (Delete, Rename — rename in Sprint 3)
//   • Swipe left → delete with confirmation
// ─────────────────────────────────────────────────────────────

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:virtual_joystick/core/theme/app_colors.dart';
import 'package:virtual_joystick/core/theme/app_text_styles.dart';
import 'package:virtual_joystick/models/joystick_config.dart';

class JoystickCard extends StatelessWidget {
  const JoystickCard({
    super.key,
    required this.config,
    required this.onTap,
    required this.onDelete,
  });

  final JoystickConfig config;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: ValueKey(config.id),
      direction: DismissDirection.endToStart,
      confirmDismiss: (_) async {
        HapticFeedback.mediumImpact();
        return await _confirmDelete(context);
      },
      onDismissed: (_) => onDelete(),
      background: _SwipeDeleteBackground(),
      child: GestureDetector(
        onTap: onTap,
        onLongPress: () {
          HapticFeedback.selectionClick();
          _showContextMenu(context);
        },
        child: _CardBody(config: config),
      ),
    );
  }

  Future<bool> _confirmDelete(BuildContext context) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Delete Joystick'),
        content: Text(
          'Delete "${config.name}"?\nThis cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.error),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    return result ?? false;
  }

  void _showContextMenu(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.bgSheet,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 8),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.border,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(config.name, style: AppTextStyles.h4),
            ),
            const SizedBox(height: 12),
            ListTile(
              leading: const Icon(Icons.play_arrow_rounded,
                  color: AppColors.success),
              title: const Text('Open & Operate'),
              onTap: () {
                Navigator.pop(context);
                onTap();
              },
            ),
            ListTile(
              leading: const Icon(Icons.edit_rounded, color: AppColors.primary),
              title: const Text('Edit / Rename'),
              subtitle: const Text('Available in Sprint 3'),
              enabled: false,
            ),
            ListTile(
              leading: const Icon(Icons.delete_outline_rounded,
                  color: AppColors.error),
              title: const Text('Delete',
                  style: TextStyle(color: AppColors.error)),
              onTap: () {
                Navigator.pop(context);
                onDelete();
              },
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}

// ── Card body ─────────────────────────────────────────────────
class _CardBody extends StatelessWidget {
  const _CardBody({required this.config});
  final JoystickConfig config;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: AppColors.cardGradient,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.3),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Header row: icon + connection badge ───────────
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _BoardIcon(boardType: config.boardType),
                _ConnectionBadge(protocol: config.protocol),
              ],
            ),
            const SizedBox(height: 12),

            // ── Joystick name ─────────────────────────────────
            Text(
              config.name,
              style: AppTextStyles.h4,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 4),

            // ── Board type ────────────────────────────────────
            Text(
              config.boardType,
              style: AppTextStyles.caption,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),

            const Spacer(),

            // ── Feature chips ─────────────────────────────────
            if (config.features.isNotEmpty)
              Wrap(
                spacing: 4,
                runSpacing: 4,
                children: config.features
                    .take(3)
                    .map((f) => _FeatureChip(label: f))
                    .toList(),
              ),

            const SizedBox(height: 10),

            // ── Footer: last used ─────────────────────────────
            Row(
              children: [
                const Icon(Icons.access_time_rounded,
                    size: 11, color: AppColors.textMuted),
                const SizedBox(width: 4),
                Text(
                  _relativeTime(config.lastUsed),
                  style: AppTextStyles.caption,
                ),
                const Spacer(),
                const Icon(Icons.chevron_right_rounded,
                    size: 16, color: AppColors.textMuted),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _relativeTime(DateTime? dt) {
    if (dt == null) return 'Never used';
    final diff = DateTime.now().difference(dt);
    if (diff.inMinutes < 1) return 'Just now';
    if (diff.inHours < 1) return '${diff.inMinutes}m ago';
    if (diff.inDays < 1) return '${diff.inHours}h ago';
    if (diff.inDays < 30) return '${diff.inDays}d ago';
    return '${(diff.inDays / 30).floor()}mo ago';
  }
}

// ── Board icon ────────────────────────────────────────────────
class _BoardIcon extends StatelessWidget {
  const _BoardIcon({required this.boardType});
  final String boardType;

  @override
  Widget build(BuildContext context) {
    final (icon, color) = _iconForBoard(boardType);
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Icon(icon, color: color, size: 22),
    );
  }

  (IconData, Color) _iconForBoard(String b) {
    final lower = b.toLowerCase();
    if (lower.contains('arduino')) {
      return (Icons.developer_board_rounded, AppColors.success);
    }
    if (lower.contains('esp')) {
      return (Icons.wifi_rounded, AppColors.accent);
    }
    if (lower.contains('raspberry')) {
      return (Icons.memory_rounded, const Color(0xFFC51A4A));
    }
    if (lower.contains('stm')) {
      return (Icons.electrical_services_rounded, AppColors.warning);
    }
    return (Icons.developer_board_outlined, AppColors.textSecondary);
  }
}

class _ConnectionBadge extends StatelessWidget {
  const _ConnectionBadge({required this.protocol});
  final String protocol;

  @override
  Widget build(BuildContext context) {
    final (label, icon, color) = _data();
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 10, color: color),
          const SizedBox(width: 3),
          Text(label,
              style: AppTextStyles.caption
                  .copyWith(color: color, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  (String, IconData, Color) _data() {
    switch (protocol) {
      case 'bluetooth_classic':
        return ('BT', Icons.bluetooth_rounded, const Color(0xFF2563EB));
      case 'ble':
        return ('BLE', Icons.bluetooth_searching_rounded, AppColors.accent);
      case 'wifi_tcp':
        return ('WiFi TCP', Icons.wifi_rounded, AppColors.success);
      case 'wifi_udp':
        return ('WiFi UDP', Icons.wifi_rounded, AppColors.success);
      default:
        return ('Unknown', Icons.help_outline, AppColors.textMuted);
    }
  }
}

// ── Feature chip ──────────────────────────────────────────────
class _FeatureChip extends StatelessWidget {
  const _FeatureChip({required this.label});
  final String label;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: AppColors.bgCardLight,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: AppColors.border),
      ),
      child: Text(
        label,
        style: AppTextStyles.caption.copyWith(fontSize: 10),
      ),
    );
  }
}

// ── Swipe-to-delete red background ────────────────────────────
class _SwipeDeleteBackground extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.error.withValues(alpha: 0.85),
        borderRadius: BorderRadius.circular(16),
      ),
      alignment: Alignment.centerRight,
      padding: const EdgeInsets.only(right: 20),
      child: const Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.delete_outline_rounded, color: Colors.white, size: 24),
          SizedBox(height: 4),
          Text('Delete',
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
