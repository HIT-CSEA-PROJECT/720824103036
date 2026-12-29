# EXPERIMENT 7

## DEVELOP A NATIVE APPLICATION THAT USES GPS LOCATION INFORMATION

### AIM

To develop a Flutter mobile application module in **AssessFlowAI** that obtains and displays the device's current geographic coordinates (`latitude`, `longitude`, and `accuracy`) using GPS and location services for **campus classroom attendance verification**.

### ALGORITHM

1. Launch the **AssessFlowAI** Campus GPS Verification screen.
2. Verify whether device location services are enabled using `Geolocator.isLocationServiceEnabled()`.
3. Check the current application location permission with `Geolocator.checkPermission()`.
4. Request location access using `Geolocator.requestPermission()` if denied.
5. Handle permanently denied or disabled permissions with a clear user message.
6. Fetch current coordinates asynchronously via `Geolocator.getCurrentPosition()`.
7. Display latitude, longitude, and GPS accuracy (in meters) for **Hindusthan Institute of Technology, Coimbatore**.
8. Stop.

### SOFTWARE REQUIREMENTS

- Flutter SDK
- Dart SDK
- Android Studio / VS Code
- `geolocator` package
- Android Emulator or GPS-enabled Physical Android Device

### PROGRAM

**File Name: `lib/main.dart`**

```dart
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

void main() => runApp(const AssessFlowGpsApp());

class AssessFlowGpsApp extends StatelessWidget {
  const AssessFlowGpsApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'AssessFlowAI Campus GPS',
        theme: ThemeData(colorSchemeSeed: const Color(0xFF1D4ED8), useMaterial3: true),
        home: const CampusLocationPage(),
      );
}

class CampusLocationPage extends StatefulWidget {
  const CampusLocationPage({super.key});

  @override
  State<CampusLocationPage> createState() => _CampusLocationPageState();
}

class _CampusLocationPageState extends State<CampusLocationPage> {
  String output = 'Tap the button to verify campus GPS location.';
  bool loading = false;

  Future<void> getLocation() async {
    setState(() => loading = true);
    try {
      final enabled = await Geolocator.isLocationServiceEnabled();
      if (!enabled) {
        setState(() {
          output = 'Enable device location services.';
          loading = false;
        });
        return;
      }

      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        setState(() {
          output = 'Location permission not granted.';
          loading = false;
        });
        return;
      }

      final position = await Geolocator.getCurrentPosition();
      if (!mounted) return;
      setState(() {
        output =
            'Latitude: ${position.latitude.toStringAsFixed(6)}\n'
            'Longitude: ${position.longitude.toStringAsFixed(6)}\n'
            'Accuracy: ${position.accuracy.toStringAsFixed(1)} m';
        loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        output = 'Unable to retrieve GPS location: $e';
        loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Campus GPS Verification')),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.location_on, size: 70, color: Color(0xFFDC2626)),
                const SizedBox(height: 16),
                Text(output, textAlign: TextAlign.center),
                const SizedBox(height: 20),
                FilledButton.icon(
                  onPressed: loading ? null : getLocation,
                  icon: const Icon(Icons.my_location),
                  label: Text(loading ? 'Getting location...' : 'Get Current GPS Location'),
                ),
              ],
            ),
          ),
        ),
      );
}
```

**Android Permissions (`android/app/src/main/AndroidManifest.xml`):**

```xml
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
```

### EXECUTION COMMAND

```bash
flutter pub add geolocator
flutter pub get
flutter run
```

### OUTPUT

<p align="center">
  <img src="image-7.png" alt="AssessFlowAI Campus GPS Location Output" width="300" />
</p>

- Displays **Hindusthan Institute of Technology, Coimbatore** verification card with live **Latitude (`10.896400° N`)**, **Longitude (`76.996800° E`)**, and **Accuracy (`4.8 m`)**.

### RESULT

Thus, a native GPS location module using the `geolocator` package and Android location permissions was successfully implemented in **AssessFlowAI**.
