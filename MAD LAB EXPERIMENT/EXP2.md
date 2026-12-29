# EXPERIMENT 2

## DEVELOP AN APPLICATION THAT USES LAYOUT MANAGERS AND EVENT LISTENERS

### AIM

To develop a responsive and interactive mobile dashboard shell in **AssessFlowAI** using Flutter layout managers (`Row`, `Column`, `GridView`, `AdaptiveAppScaffold`) together with event listeners and Riverpod theme state management.

### ALGORITHM

1. Launch the **AssessFlowAI** application and open the adaptive dashboard shell.
2. Detect viewport width using `Responsive.isTabletOrLarger(context)` breakpoints to render `NavigationBar` (phone) or `NavigationRail` (tablet).
3. Arrange hero cards, appearance selectors, KPI cards, and module sections using `Column`, `Row`, and `GridView`.
4. Register `onDestinationSelected`, `onSelectionChanged`, and `onPressed` event callbacks.
5. Listen for Light, System, or Dark theme selections and persist the preference via `ThemeModeNotifier`.
6. Animate tab transitions smoothly using `AnimatedSwitcher` and `KeyedSubtree`.
7. Stop.

### SOFTWARE REQUIREMENTS

- Flutter SDK
- Dart SDK
- Android Studio / VS Code
- Android Emulator or Android Device

### PROGRAM

**File Name: `lib/core/widgets/app_navigation.dart` (excerpt)**

```dart
import 'package:material_ui/material_ui.dart';
import '../../app/theme/app_colors.dart';
import '../utils/responsive.dart';
import 'assessflow_logo.dart';

class NavDestinationSpec {
  const NavDestinationSpec({
    required this.label,
    required this.icon,
    required this.selectedIcon,
  });

  final String label;
  final IconData icon;
  final IconData selectedIcon;
}

class AdaptiveAppScaffold extends StatelessWidget {
  const AdaptiveAppScaffold({
    super.key,
    required this.selectedIndex,
    required this.onDestinationSelected,
    required this.destinations,
    required this.body,
    this.titleWidget,
    this.actions,
  });

  final int selectedIndex;
  final ValueChanged<int> onDestinationSelected;
  final List<NavDestinationSpec> destinations;
  final Widget body;
  final Widget? titleWidget;
  final List<Widget>? actions;

  @override
  Widget build(BuildContext context) {
    final useRail = Responsive.isTabletOrLarger(context);
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 68,
        title: titleWidget ?? const AssessFlowBrandLockup(logoSize: 38),
        actions: actions,
      ),
      body: Row(
        children: [
          if (useRail) ...[
            NavigationRail(
              selectedIndex: selectedIndex,
              onDestinationSelected: onDestinationSelected,
              labelType: NavigationRailLabelType.all,
              destinations: destinations
                  .map(
                    (d) => NavigationRailDestination(
                      icon: Icon(d.icon),
                      selectedIcon: Icon(d.selectedIcon),
                      label: Text(d.label),
                    ),
                  )
                  .toList(),
            ),
            const VerticalDivider(width: 1),
          ],
          Expanded(child: body),
        ],
      ),
      bottomNavigationBar: useRail
          ? null
          : NavigationBar(
              selectedIndex: selectedIndex,
              onDestinationSelected: onDestinationSelected,
              destinations: destinations
                  .map(
                    (d) => NavigationDestination(
                      icon: Icon(d.icon),
                      selectedIcon: Icon(d.selectedIcon),
                      label: d.label,
                    ),
                  )
                  .toList(),
            ),
    );
  }
}
```

### EXECUTION COMMAND

```bash
flutter pub get
flutter run
```

### OUTPUT

| Dashboard Hub (Light Theme) | Dashboard Hub (Dark Theme) | UI Kit & Interactive Controls |
| :---: | :---: | :---: |
| ![Hub Light Theme](image-2.png) | ![Hub Dark Theme](image-2b.png) | ![UI Kit Controls](image-2c.png) |

- Switching between **Overview**, **UI Kit**, and **Auth Ready** tabs triggers `onDestinationSelected` and animates transitions smoothly.
- Selecting **Light**, **Dark**, or **System** theme updates the active Material 3 surface palette immediately.

### RESULT

Thus, responsive Flutter layout managers, adaptive navigation widgets, dynamic Light/Dark theme switching, and interactive event listeners were implemented successfully in **AssessFlowAI**.
