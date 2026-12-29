import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/theme_provider.dart';
import '../utils/responsive.dart';
import 'app_buttons.dart';
import 'assessflow_logo.dart';

/// Destination descriptor for [AdaptiveAppScaffold].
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

/// Adaptive Material 3 navigation shell that uses a bottom [NavigationBar] on
/// phones and a [NavigationRail] on tablets and landscape wide screens.
class AdaptiveAppScaffold extends StatelessWidget {
  const AdaptiveAppScaffold({
    super.key,
    required this.selectedIndex,
    required this.onDestinationSelected,
    required this.destinations,
    required this.body,
    this.titleWidget,
    this.actions,
    this.floatingActionButton,
  });

  final int selectedIndex;
  final ValueChanged<int> onDestinationSelected;
  final List<NavDestinationSpec> destinations;
  final Widget body;
  final Widget? titleWidget;
  final List<Widget>? actions;
  final Widget? floatingActionButton;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final useRail = Responsive.isTabletOrLarger(context);

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 68,
        titleSpacing: Responsive.horizontalPadding(context),
        title: titleWidget ?? const AssessFlowBrandLockup(logoSize: 38),
        actions: [
          ...?actions,
          SizedBox(width: Responsive.horizontalPadding(context) - 4),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(
            height: 1,
            color: palette.border.withValues(alpha: 0.7),
          ),
        ),
      ),
      body: Row(
        children: [
          if (useRail) ...[
            NavigationRail(
              selectedIndex: selectedIndex,
              onDestinationSelected: onDestinationSelected,
              labelType: NavigationRailLabelType.all,
              minWidth: 88,
              groupAlignment: -0.75,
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
            VerticalDivider(width: 1, thickness: 1, color: palette.border),
          ],
          Expanded(child: body),
        ],
      ),
      floatingActionButton: floatingActionButton,
      bottomNavigationBar: useRail
          ? null
          : DecoratedBox(
              decoration: BoxDecoration(
                color: palette.cardSurface,
                border: Border(
                  top: BorderSide(color: palette.border, width: 1),
                ),
              ),
              child: NavigationBar(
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
            ),
    );
  }
}

/// Quick header action button to toggle between Light and Dark themes.
class ThemeToggleButton extends ConsumerWidget {
  const ThemeToggleButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = context.isDarkMode;
    return AssessFlowIconButton(
      icon: isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
      tooltip: isDark ? 'Switch to Light Mode' : 'Switch to Dark Mode',
      accentColor: isDark ? AppColors.electricCyan : AppColors.deepBlue,
      onPressed: () {
        final platformBrightness = MediaQuery.platformBrightnessOf(context);
        ref
            .read(themeModeProvider.notifier)
            .toggleLightDark(platformBrightness);
      },
    );
  }
}
