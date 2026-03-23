/// App-wide constants for VirtoStick.
class AppConstants {
  AppConstants._();

  // ── App info ───────────────────────────────────────────────────────────────
  static const String appName = 'VirtoStick';
  static const String appVersion = '1.0.0';
  static const String appTagline = 'Universal Virtual Joystick Generator';

  // ── Firestore collection names ────────────────────────────────────────────
  static const String usersCollection = 'users';
  static const String joysticksSubcollection = 'joysticks';
  static const String boardsCollection = 'boards';
  static const String colUsers = 'users';
  static const String colJoysticks = 'joysticks';

  // ── Hive box names ────────────────────────────────────────────────────────
  static const String joystickConfigsBox = 'joystick_configs';
  static const String boxJoysticks = 'joystick_configs';

  // ── Free tier limits ──────────────────────────────────────────────────────
  static const int freeJoystickLimit = 2;

  // ── UI constants ──────────────────────────────────────────────────────────
  static const double pagePadding = 24.0;
  static const double buttonRadius = 14.0;
  static const double avatarRadius = 16.0;

  // ── Timing ────────────────────────────────────────────────────────────────
  static const Duration splashDuration = Duration(milliseconds: 2200);

  // ── BLE ────────────────────────────────────────────────────────────────────
  static const int bleFrameHeader = 0xAA;
  static const Duration bleSendInterval = Duration(milliseconds: 100);
  static const Duration bleScanTimeout = Duration(seconds: 10);
}
