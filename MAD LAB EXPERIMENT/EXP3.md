# EXPERIMENT 3

## DEVELOP AN APPLICATION THAT MAKES USE OF DATABASES

### AIM

To develop a secure local persistence and backend-synchronized database layer in **AssessFlowAI** using `SharedPreferences` for non-sensitive preferences, Android Keystore-backed `FlutterSecureStorage` for encrypted JWT tokens, and PostgreSQL/Prisma REST APIs via `Dio`.

### ALGORITHM

1. Initialize `SharedPreferences` before app startup and inject it into the Riverpod `ProviderScope`.
2. Read the persisted onboarding completion flag and Light/Dark/System theme mode.
3. Initialize `FlutterSecureStorage` backed by Android Keystore for encrypted credential storage.
4. Save the authenticated JWT token and serialized `SessionUser` JSON upon login.
5. Attach `Authorization: Bearer <token>` automatically to outgoing REST API requests via a `Dio` interceptor.
6. Fetch academic records, attendance percentages, and AR2025 40-mark internal assessment scores from `/api/student/overview`.
7. Clear encrypted tokens cleanly upon logout or HTTP 401 session expiration.
8. Stop.

### SOFTWARE REQUIREMENTS

- Flutter SDK
- Dart SDK
- Android Studio / VS Code
- `shared_preferences`, `flutter_secure_storage`, `dio`, `flutter_riverpod`
- AssessFlowAI PostgreSQL / Prisma Backend (`https://assessflow-ai.vercel.app`)

### PROGRAM

**File Name: `lib/core/storage/preferences_service.dart`**

```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../constants/app_constants.dart';

final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError('SharedPreferences must be overridden at app startup');
});

class PreferencesService {
  const PreferencesService(this._prefs);
  final SharedPreferences _prefs;

  bool get isOnboardingCompleted =>
      _prefs.getBool(AppConstants.prefOnboardingCompleted) ?? false;

  Future<void> setOnboardingCompleted(bool completed) async {
    await _prefs.setBool(AppConstants.prefOnboardingCompleted, completed);
  }

  ThemeMode get themeMode {
    final raw = _prefs.getString(AppConstants.prefThemeMode);
    return switch (raw) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    final serialized = switch (mode) {
      ThemeMode.light => 'light',
      ThemeMode.dark => 'dark',
      ThemeMode.system => 'system',
    };
    await _prefs.setString(AppConstants.prefThemeMode, serialized);
  }
}
```

**File Name: `lib/core/storage/secure_storage_service.dart`**

```dart
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorageService {
  SecureStorageService(this._storage);
  final FlutterSecureStorage _storage;

  static const String _keyAuthToken = 'assessflow_jwt_token';
  static const String _keyCachedUserJson = 'assessflow_session_user_json';

  Future<String?> readToken() => _storage.read(key: _keyAuthToken);

  Future<void> saveToken(String token) =>
      _storage.write(key: _keyAuthToken, value: token);

  Future<void> saveCachedUserJson(String json) =>
      _storage.write(key: _keyCachedUserJson, value: json);

  Future<void> clearSession() async {
    await Future.wait([
      _storage.delete(key: _keyAuthToken),
      _storage.delete(key: _keyCachedUserJson),
    ]);
  }
}
```

### EXECUTION COMMAND

```bash
flutter pub add shared_preferences flutter_secure_storage dio
flutter pub get
flutter run
```

### OUTPUT

| AR2025 Performance & Data Sync | Progress Rings & Component Storage |
| :---: | :---: |
| ![AR2025 Data Sync Preview](image-3.png) | ![Progress Rings and Search UI](image-3b.png) |

- User theme and onboarding state persist across app restarts via `SharedPreferences`.
- Encrypted session JWTs remain protected in Android Keystore via `FlutterSecureStorage` and hydrate PostgreSQL data from `/api/student/overview`.

### RESULT

Thus, the local persistence layer using `SharedPreferences` and `FlutterSecureStorage`, synchronized with the PostgreSQL/Prisma backend APIs via `Dio`, was successfully implemented in **AssessFlowAI**.
