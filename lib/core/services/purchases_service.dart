class PurchasesService {
  static Future<void> init() async {
    // Free app; no purchases initialization required.
  }

  static Future<bool> isProUser() async {
    // App is fully free, treat as pro.
    return true;
  }

  static Future<void> purchasePro([dynamic package]) async {
    // No-op for free app.
  }
}
