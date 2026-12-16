import 'package:flutter/foundation.dart' show kIsWeb;

/// Backend API configuration.
/// - Android emulator: use http://10.0.2.2:8000
/// - iOS simulator: use http://localhost:8000
/// - Physical device: use `http://<YOUR_LAN_IP>:8000`
/// Keep production URL separate (e.g. via --dart-define).
class ApiConfig {
  static const String baseUrl = String.fromEnvironment(
    'API_BASE_URL',
    // Browser requests use the current deployment's /api routes.
    defaultValue: kIsWeb ? '' : 'http://10.0.2.2:8000',
  );
}
