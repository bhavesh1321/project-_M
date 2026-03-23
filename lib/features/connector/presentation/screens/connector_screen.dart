import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:virtual_joystick/core/theme/app_colors.dart';

/// Placeholder screen for the BLE/Wi-Fi Connector (Sprint 2+).
class ConnectorScreen extends StatelessWidget {
  const ConnectorScreen({super.key, required this.joystickId});

  final String joystickId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded, color: Colors.white70),
          onPressed: () => context.go('/home'),
        ),
        title: const Text(
          'Connect',
          style: TextStyle(
            fontFamily: 'Inter',
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.bluetooth_searching_rounded,
              size: 72,
              color: AppColors.accent.withValues(alpha: 0.3),
            ),
            const SizedBox(height: 16),
            const Text(
              'Connector',
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Joystick: $joystickId\nComing in Sprint 2',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontFamily: 'Inter',
                fontSize: 14,
                color: Colors.white38,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
