# EXPERIMENT 1

## IMPLEMENT AN APPLICATION WITH BASIC LOGIN AND LANDING PAGE CREATION

### AIM

To design and develop the **AssessFlowAI** Flutter mobile application containing an animated splash screen, an interactive onboarding landing flow, and a secure institutional login page using Material Design 3 and JWT-based authentication.

### ALGORITHM

1. Start the **AssessFlowAI** Flutter application.
2. Initialize Flutter bindings, edge-to-edge UI styling, and `SharedPreferences`.
3. Display the animated Splash Screen with the AssessFlowAI logo mark and tagline (*From Performance to Potential*).
4. Check local onboarding completion status and present the 3-slide onboarding landing flow.
5. Display the institutional login page accepting email and password.
6. Validate both fields and submit credentials to `POST /api/auth/login`.
7. Store the returned Bearer JWT token securely inside Android Keystore via `FlutterSecureStorage`.
8. Route the authenticated user to their verified role workspace (`Student`, `Teacher`, `HOD`, `Principal`, or `Admin`); otherwise display an error message.
9. Stop.

### SOFTWARE REQUIREMENTS

- Flutter SDK
- Dart SDK
- Android Studio / VS Code
- Android Emulator or Android Device
- `dio`, `flutter_riverpod`, `flutter_secure_storage`, `shared_preferences`

### PROGRAM

**File Name: `lib/main.dart`**

```dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'app/app.dart';
import 'core/storage/preferences_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      systemNavigationBarColor: Colors.transparent,
    ),
  );

  final prefs = await SharedPreferences.getInstance();

  runApp(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
      ],
      child: const AssessFlowApp(),
    ),
  );
}
```

**File Name: `lib/features/auth/data/auth_repository.dart` (excerpt)**

```dart
import 'package:dio/dio.dart';
import '../../../core/config/app_config.dart';
import '../../../core/errors/api_exception.dart';
import '../../../core/storage/secure_storage_service.dart';
import '../domain/session_user.dart';

class AuthRepository {
  AuthRepository({
    required this._dio,
    required this._secureStorage,
  });

  final Dio _dio;
  final SecureStorageService _secureStorage;

  Future<SessionUser> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        AppConfig.loginPath,
        data: {
          'email': email.trim().toLowerCase(),
          'password': password,
        },
      );

      final data = response.data;
      final token = data?['token']?.toString().trim() ?? '';
      if (data == null || data['user'] is! Map<String, dynamic> || token.isEmpty) {
        throw const ApiException(
          message: 'Unexpected response from authentication server.',
        );
      }

      final user = SessionUser.fromJson(data['user'] as Map<String, dynamic>);
      await _secureStorage.saveToken(token);
      await _secureStorage.saveCachedUserJson(user.toRawJson());
      return user;
    } on DioException catch (error) {
      throw ApiException.fromDio(error);
    }
  }
}
```

**File Name: `lib/features/auth/presentation/login_screen.dart` (excerpt)**

```dart
Future<void> _handleSignIn() async {
  FocusScope.of(context).unfocus();
  if (!_formKey.currentState!.validate()) return;

  final user = await ref.read(authControllerProvider.notifier).signIn(
        email: _emailController.text,
        password: _passwordController.text,
      );

  if (!mounted || user == null) return;
  context.go(user.role.routePath);
}
```

### EXECUTION COMMAND

```bash
flutter pub get
flutter run
```

### OUTPUT

| Animated Splash Screen | Onboarding Landing Page | Institutional Sign-In Form |
| :---: | :---: | :---: |
| ![AssessFlowAI Splash Screen](image.png) | ![AssessFlowAI Onboarding](image-1b.png) | ![AssessFlowAI Login Form](image-1.png) |

1. **Splash & Onboarding:** Displays the AssessFlowAI crest, tagline (*From Performance to Potential*), and AR2025 feature slides.
2. **Institutional Login:** Accepts student/faculty institutional credentials (`aarav.25cs001@assessflow.edu`), validates inputs, and routes users to their verified role dashboard.

### RESULT

Thus, the **AssessFlowAI** Flutter application with an animated splash screen, interactive onboarding landing pages, and secure JWT institutional login interface was implemented successfully.
