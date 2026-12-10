import 'package:flutter/material.dart';

import 'breakpoints.dart';

/// Builder signature providing the current [DeviceScreenType] and constraints.
typedef ResponsiveWidgetBuilder = Widget Function(
  BuildContext context,
  DeviceScreenType deviceType,
  BoxConstraints constraints,
);

/// Builds widgets adaptively based on parent [LayoutBuilder] constraints
/// (falling back smoothly to viewport width for full-page sections).
class ResponsiveBuilder extends StatelessWidget {
  const ResponsiveBuilder({
    super.key,
    required this.builder,
    this.useViewportWidth = true,
  });

  final ResponsiveWidgetBuilder builder;
  final bool useViewportWidth;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = useViewportWidth
            ? MediaQuery.sizeOf(context).width
            : constraints.maxWidth;
        final deviceType = Breakpoints.fromWidth(width);
        return builder(context, deviceType, constraints);
      },
    );
  }
}

/// Declarative adaptive layout choosing distinct widgets per breakpoint.
class ResponsiveLayout extends StatelessWidget {
  const ResponsiveLayout({
    super.key,
    required this.mobile,
    this.tablet,
    required this.desktop,
    this.largeDesktop,
  });

  final Widget mobile;
  final Widget? tablet;
  final Widget desktop;
  final Widget? largeDesktop;

  @override
  Widget build(BuildContext context) {
    return ResponsiveBuilder(
      builder: (context, deviceType, _) {
        return switch (deviceType) {
          DeviceScreenType.mobile => mobile,
          DeviceScreenType.tablet => tablet ?? mobile,
          DeviceScreenType.desktop => desktop,
          DeviceScreenType.largeDesktop => largeDesktop ?? desktop,
        };
      },
    );
  }
}

/// Resolves a typed value (such as columns, padding, or font scale) by width.
T responsiveValue<T>({
  required double width,
  required T mobile,
  T? tablet,
  required T desktop,
  T? largeDesktop,
}) {
  return switch (Breakpoints.fromWidth(width)) {
    DeviceScreenType.mobile => mobile,
    DeviceScreenType.tablet => tablet ?? mobile,
    DeviceScreenType.desktop => desktop,
    DeviceScreenType.largeDesktop => largeDesktop ?? desktop,
  };
}
