import 'dart:io';

class Config {
  // Dynamically select base URL for emulator/device
  static String get baseUrl {
    const defaultLocal = 'http://127.0.0.1:6070';
    const androidEmuLocal = 'http://10.0.2.2:6070';
    // If running on Android emulator, use 10.0.2.2
    if (Platform.isAndroid) {
      return androidEmuLocal;
    }
    return defaultLocal;
  }

  static const String agmarknetAPIKey = 'AGMARKNET_API_KEY';

  // When true, app skips auth and opens MainScreen directly.
  static const bool skipAuth = true;
}