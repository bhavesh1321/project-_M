import 'package:flutter/material.dart';

/// Centralized colour palette for VirtoStick.
class AppColors {
  AppColors._();

  // ── Backgrounds ───────────────────────────────────────────────────────────
  static const Color background = Color(0xFF0D0D0D);
  static const Color bgDark = Color(0xFF0D0D0D);
  static const Color surface = Color(0xFF1A1A2E);
  static const Color surfaceAlt = Color(0xFF16213E);
  static const Color card = Color(0xFF1E1E30);
  static const Color bgCard = Color(0xFF1E1E30);
  static const Color bgCardLight = Color(0xFF2A2A40);
  static const Color bgSheet = Color(0xFF181828);
  static const Color border = Color(0xFF2C2C3E);
  static const Color borderLight = Color(0xFF3A3A50);

  // ── Brand / Primary ────────────────────────────────────────────────────────
  static const Color primary = Color(0xFF3A7BD5);
  static const Color primaryLight = Color(0xFF6DA3F0);
  static const Color accent = Color(0xFF00D2FF);
  static const Color accentDim = Color(0xFF0A6E8A);
  static const Color accentSecondary = Color(0xFF3A7BD5);

  // ── Semantic ──────────────────────────────────────────────────────────────
  static const Color error = Colors.redAccent;
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFFC107);

  // ── Text / Icons ──────────────────────────────────────────────────────────
  static const Color textPrimary = Colors.white;
  static const Color textSecondary = Colors.white70;
  static const Color textTertiary = Colors.white54;
  static const Color textQuaternary = Colors.white38;
  static const Color textMuted = Colors.white38;
  static const Color textDisabled = Colors.white24;

  // ── Gradients ─────────────────────────────────────────────────────────────
  static const LinearGradient backgroundGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [background, surface, surfaceAlt],
  );

  static const LinearGradient bgGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [background, surface, surfaceAlt],
  );

  static const LinearGradient accentGradient = LinearGradient(
    colors: [accent, accentSecondary],
  );

  static const LinearGradient cardGradient = LinearGradient(
    colors: [surface, surfaceAlt],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, accent],
  );
}
