# EXPERIMENT 9

## DEVELOP A MOBILE APPLICATION TO SEND AN EMAIL

### AIM

To develop a Flutter mobile application module in **AssessFlowAI** that prepares an academic support / lab review email with recipient, subject, and message body and opens the device's installed email application using `url_launcher`.

### ALGORITHM

1. Launch the **AssessFlowAI** Advisor Support Email Composer screen.
2. Provide pre-validated `TextEditingController` inputs for Recipient Email (`hod.cse@assessflow.edu`), Subject, and Message body.
3. Wait for the user to tap **Open Email App**.
4. Construct a `Uri(scheme: 'mailto', path: ..., queryParameters: {'subject': ..., 'body': ...})`.
5. Invoke `launchUrl(uri, mode: LaunchMode.externalApplication)` using the `url_launcher` package.
6. Launch the external email app (Gmail / default mail client) pre-filled with recipient, subject, and message.
7. Display a `SnackBar` warning if no compatible email client is installed.
8. Dispose text controllers cleanly and stop.

### SOFTWARE REQUIREMENTS

- Flutter SDK
- Dart SDK
- Android Studio / VS Code
- `url_launcher` package
- Android Emulator or Physical Android Device with an email client installed

### PROGRAM

**File Name: `lib/main.dart`**

```dart
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void main() => runApp(const AssessFlowEmailApp());

class AssessFlowEmailApp extends StatelessWidget {
  const AssessFlowEmailApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'AssessFlowAI Support Email',
        theme: ThemeData(colorSchemeSeed: const Color(0xFF1D4ED8), useMaterial3: true),
        home: const SupportEmailPage(),
      );
}

class SupportEmailPage extends StatefulWidget {
  const SupportEmailPage({super.key});

  @override
  State<SupportEmailPage> createState() => _SupportEmailPageState();
}

class _SupportEmailPageState extends State<SupportEmailPage> {
  final to = TextEditingController(text: 'hod.cse@assessflow.edu');
  final subject = TextEditingController(
    text: 'AR2025 Lab Record Review Request (720824103036)',
  );
  final body = TextEditingController(
    text:
        'Respected Faculty,\nPlease review my 24CS501 MAD Lab Records (Experiments 1 to 9) for AssessFlowAI.\nRegards,\nS. Dhanusree (720824103036)',
  );

  Future<void> compose() async {
    final uri = Uri(
      scheme: 'mailto',
      path: to.text.trim(),
      queryParameters: {
        'subject': subject.text,
        'body': body.text,
      },
    );

    if (!await launchUrl(uri, mode: LaunchMode.externalApplication) && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No email application is available.')),
      );
    }
  }

  @override
  void dispose() {
    to.dispose();
    subject.dispose();
    body.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Academic Support Email')),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              TextField(
                controller: to,
                decoration: const InputDecoration(
                  labelText: 'Recipient Email',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: subject,
                decoration: const InputDecoration(
                  labelText: 'Subject',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: body,
                maxLines: 5,
                decoration: const InputDecoration(
                  labelText: 'Message',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: compose,
                icon: const Icon(Icons.email_rounded),
                label: const Text('Open Email App'),
              ),
            ],
          ),
        ),
      );
}
```

### EXECUTION COMMAND

```bash
flutter pub add url_launcher
flutter pub get
flutter run
```

### OUTPUT

<p align="center">
  <img src="image-9.png" alt="AssessFlowAI Support Email Composer Output" width="300" />
</p>

- Pre-populates `hod.cse@assessflow.edu`, subject `AR2025 Lab Record Review Request (720824103036)`, and message body.
- Tapping **Open Email App** launches the installed mail client ready to send.

### RESULT

Thus, a Flutter mobile application module to compose and launch academic support emails using `url_launcher` was successfully implemented in **AssessFlowAI**.
