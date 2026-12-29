# EXPERIMENT 6

## IMPLEMENT AN APPLICATION THAT CREATES AN ALERT UPON RECEIVING A MESSAGE

### AIM

To develop a Flutter mobile application module in **AssessFlowAI** that generates a high-priority system notification and in-app banner alert whenever an academic message is received from a faculty advisor or HOD.

### ALGORITHM

1. Start the **AssessFlowAI** Flutter application.
2. Initialize `FlutterLocalNotificationsPlugin` and Android initialization settings.
3. Request Android 13+ notification permissions if not already granted.
4. Configure the `faculty_messages` notification channel with `Importance.max` and `Priority.high`.
5. Display the Faculty Message Alert workspace for student **S. DHANUSREE (`720824103036`)**.
6. Receive or simulate an incoming faculty message payload.
7. Trigger both an in-app banner and Android system notification alert (`plugin.show()`).
8. Display message metadata, sender, and delivery channel cleanly.
9. Stop.

### SOFTWARE REQUIREMENTS

- Flutter SDK
- Dart SDK
- Android Studio / VS Code
- `flutter_local_notifications` package
- Android 13+ Emulator or Physical Android Device

### PROGRAM

**File Name: `lib/main.dart`**

```dart
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

final plugin = FlutterLocalNotificationsPlugin();

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await plugin.initialize(
    const InitializationSettings(
      android: AndroidInitializationSettings('@mipmap/ic_launcher'),
    ),
  );

  runApp(const AssessFlowMessageAlertApp());
}

class AssessFlowMessageAlertApp extends StatelessWidget {
  const AssessFlowMessageAlertApp({super.key});

  Future<void> receiveFacultyMessage() async {
    final androidPlugin = plugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>();
    await androidPlugin?.requestNotificationsPermission();

    const details = NotificationDetails(
      android: AndroidNotificationDetails(
        'faculty_messages',
        'Faculty Support Messages',
        channelDescription: 'Alerts when a faculty advisor or HOD sends a message',
        importance: Importance.max,
        priority: Priority.high,
      ),
    );

    await plugin.show(
      2,
      'New Message from Prof. Ananya Krishnan',
      'Your Digital Lab Record Exp #04 submission is due Friday 5:00 PM under AR2025.',
      details,
    );
  }

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'AssessFlowAI Message Alert',
        home: Scaffold(
          appBar: AppBar(title: const Text('Incoming Message Alert')),
          body: Center(
            child: FilledButton(
              onPressed: receiveFacultyMessage,
              child: const Text('Simulate Incoming Faculty Message'),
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

<p align="center">
  <img src="image-6.png" alt="AssessFlowAI Incoming Faculty Message Alert" width="300" />
</p>

- **Alert Title:** `New Message from Prof. Ananya Krishnan`
- **Message Body:** `Your Digital Lab Record Exp #04 submission is due Friday 5:00 PM under AR2025.`
- **Channel:** `faculty_messages` (`Importance.max`, `Priority.high`)

### RESULT

Thus, a Flutter mobile application module generating high-priority message alerts upon receiving faculty communication was successfully implemented in **AssessFlowAI**.
