# EXPERIMENT 4

## IMPLEMENT AN APPLICATION THAT USES MULTI-THREADING

### AIM

To execute a computationally intensive **AR2025 internal assessment aggregate** calculation inside a background Dart `Isolate` (`Isolate.run()`) without blocking the **AssessFlowAI** Flutter user interface.

### ALGORITHM

1. Launch the **AssessFlowAI** multi-threading analytics screen.
2. Wait for the user to press the **Run Background Isolate Task** button.
3. Set the loading flag to `true` so the UI remains responsive.
4. Spawn a background worker using `Isolate.run()`.
5. Execute 10,000,000 iterative aggregate calculations in the background isolate.
6. Receive the computed sum asynchronously on the main UI isolate.
7. Verify `mounted` and update the displayed cohort aggregate using `setState()`.
8. Stop.

### SOFTWARE REQUIREMENTS

- Flutter SDK
- Dart SDK (`dart:isolate`)
- Android Studio / VS Code
- Android Emulator or Physical Android Device

### PROGRAM

**File Name: `lib/main.dart`**

```dart
import 'dart:isolate';
import 'package:flutter/material.dart';

int calculateCohortAggregate(int limit) {
  var total = 0;
  for (var i = 1; i <= limit; i++) {
    total += i;
  }
  return total;
}

Future<int> runInBackgroundIsolate(int limit) async {
  return Isolate.run(() => calculateCohortAggregate(limit));
}

void main() => runApp(const AssessFlowIsolateApp());

class AssessFlowIsolateApp extends StatelessWidget {
  const AssessFlowIsolateApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'AssessFlowAI Multi-Threading',
        theme: ThemeData(
          colorSchemeSeed: const Color(0xFF1D4ED8),
          useMaterial3: true,
        ),
        home: const IsolateComputePage(),
      );
}

class IsolateComputePage extends StatefulWidget {
  const IsolateComputePage({super.key});

  @override
  State<IsolateComputePage> createState() => _IsolateComputePageState();
}

class _IsolateComputePageState extends State<IsolateComputePage> {
  String result = 'Tap the button to compute AR2025 cohort aggregates.';
  bool loading = false;

  Future<void> runTask() async {
    setState(() {
      loading = true;
      result = 'Calculating inside background Dart Isolate...';
    });

    final answer = await runInBackgroundIsolate(10000000);
    if (!mounted) return;

    setState(() {
      loading = false;
      result = 'Sum (1..10,000,000) = $answer';
    });
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Multi-Threading / Isolate')),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.memory_rounded, size: 64, color: Color(0xFF1D4ED8)),
                const SizedBox(height: 16),
                Text(result, textAlign: TextAlign.center),
                const SizedBox(height: 20),
                FilledButton.icon(
                  onPressed: loading ? null : runTask,
                  icon: const Icon(Icons.play_arrow_rounded),
                  label: Text(loading ? 'Computing...' : 'Run Background Isolate Task'),
                ),
              ],
            ),
          ),
        ),
      );
}
```

### EXECUTION COMMAND

```bash
flutter pub get
flutter run
```

### OUTPUT

<p align="center">
  <img src="image-4.png" alt="AssessFlowAI Multi-Threading Isolate Output" width="300" />
</p>

- Pressing **Run Background Isolate Task** offloads all 10,000,000 iterations to a separate Dart Isolate via `Isolate.run()`.
- The screen displays the computed aggregate (`Sum (1..10,000,000) = 50000005000000`) with zero UI frame drops.

### RESULT

Thus, a Flutter application using Dart `Isolate.run()` was successfully implemented in **AssessFlowAI** to perform intensive computations on a background thread without blocking the main user interface.
