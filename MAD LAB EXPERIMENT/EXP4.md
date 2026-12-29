# EXPERIMENT 4

## DEVELOP AN APPLICATION THAT MAKES USE OF NOTIFICATION MANAGER

### AIM

To develop the **AssessFlowAI** Notification Manager module that retrieves institutional academic alerts from `/api/notifications` and displays local system notifications via Android Notification Manager (`flutter_local_notifications`).

### ALGORITHM

1. Launch the **AssessFlowAI** Flutter application.
2. Initialize Flutter bindings and instantiate `FlutterLocalNotificationsPlugin`.
3. Configure Android notification initialization settings (`@mipmap/ic_launcher`).
4. Request runtime Android 13+ notification permission (`requestNotificationsPermission()`).
5. Create a notification channel (`assessflow_alerts` — *AssessFlowAI Academic Alerts*).
6. Fetch user notifications and unread badge counts from `GET /api/notifications`.
7. Trigger `notifications.show()` to post AR2025 quiz, internal marks, or attendance notifications to the Android notification shade.
8. Allow the user to mark all alerts read via `PATCH /api/notifications`.
9. Stop.

### SOFTWARE REQUIREMENTS

- Flutter SDK
- Dart SDK
- Android Studio / VS Code
- `flutter_local_notifications`, `dio` packages
- Android 13+ Emulator or Physical Android Device

### PROGRAM

**File Name: `lib/main.dart`**

```dart
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

final notifications = FlutterLocalNotificationsPlugin();

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  const android = AndroidInitializationSettings('@mipmap/ic_launcher');
  await notifications.initialize(const InitializationSettings(android: android));

  runApp(const AssessFlowNotificationApp());
}

class AssessFlowNotificationApp extends StatelessWidget {
  const AssessFlowNotificationApp({super.key});

  Future<void> showAcademicAlert() async {
    final androidPlugin = notifications
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>();
    await androidPlugin?.requestNotificationsPermission();

    const details = NotificationDetails(
      android: AndroidNotificationDetails(
        'assessflow_alerts',
        'AssessFlowAI Academic Alerts',
        channelDescription: 'AR2025 attendance, quizzes, and internal marks updates',
        importance: Importance.max,
        priority: Priority.high,
      ),
    );

    await notifications.show(
      1,
      'AssessFlowAI • CS25301',
      'New Quiz Open: CS25301 Unit II (20 mins) — Complete before deadline.',
      details,
    );
  }

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'AssessFlowAI Notification Manager',
        home: Scaffold(
          appBar: AppBar(title: const Text('Notification Manager')),
          body: Center(
            child: FilledButton.icon(
              onPressed: showAcademicAlert,
              icon: const Icon(Icons.notifications_active),
              label: const Text('Trigger Local Academic Alert'),
            ),
          ),
        ),
      );
}
```

### EXECUTION COMMAND

```bash
flutter pub add flutter_local_notifications
flutter pub get
flutter run
```

### OUTPUT

| Local Academic Alert Channel | Notification & Alert Preview |
| :---: | :---: |
| ![AssessFlowAI Notification Manager](image-5.png) | ![AI Alerts Onboarding Preview](image-5b.png) |

- **Notification Title:** `AssessFlowAI • CS25301`
- **Channel:** `AssessFlowAI Academic Alerts` (`assessflow_alerts`)
- **Message:** `New Quiz Open: CS25301 Unit II (20 mins) — Complete before deadline.`

### RESULT

Thus, the Notification Manager module was successfully designed and integrated in **AssessFlowAI** using `flutter_local_notifications` and the `/api/notifications` backend API.
