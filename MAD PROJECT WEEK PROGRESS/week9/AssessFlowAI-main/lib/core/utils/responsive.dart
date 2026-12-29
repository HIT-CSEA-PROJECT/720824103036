import 'package:material_ui/material_ui.dart';
import '../constants/app_constants.dart';

/// Responsive screen classification and layout sizing helpers for phones and tablets.
enum DeviceScreenClass { phone, tablet, largeTablet }

abstract final class Responsive {
  static DeviceScreenClass of(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    if (width >= AppConstants.largeTabletBreakpoint) {
      return DeviceScreenClass.largeTablet;
    }
    if (width >= AppConstants.tabletBreakpoint) {
      return DeviceScreenClass.tablet;
    }
    return DeviceScreenClass.phone;
  }

  static bool isTabletOrLarger(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= AppConstants.tabletBreakpoint;

  static bool isLandscape(BuildContext context) =>
      MediaQuery.orientationOf(context) == Orientation.landscape;

  static double horizontalPadding(BuildContext context) {
    return switch (of(context)) {
      DeviceScreenClass.phone => 20,
      DeviceScreenClass.tablet => 28,
      DeviceScreenClass.largeTablet => 36,
    };
  }

  static int gridColumns(BuildContext context, {int phone = 1, int tablet = 2, int large = 3}) {
    return switch (of(context)) {
      DeviceScreenClass.phone => phone,
      DeviceScreenClass.tablet => tablet,
      DeviceScreenClass.largeTablet => large,
    };
  }
}

/// Centers content on wide tablets while remaining edge-padded on mobile screens.
class ResponsiveContainer extends StatelessWidget {
  const ResponsiveContainer({
    super.key,
    required this.child,
    this.maxWidth = AppConstants.maxTabletContentWidth,
    this.padding,
  });

  final Widget child;
  final double maxWidth;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final resolvedPadding = padding ??
        EdgeInsets.symmetric(horizontal: Responsive.horizontalPadding(context));
    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: Padding(
          padding: resolvedPadding,
          child: child,
        ),
      ),
    );
  }
}
