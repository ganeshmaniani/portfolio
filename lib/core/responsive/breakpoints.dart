import 'package:flutter/material.dart';

/// Semantic device size classes aligned with responsive layout requirements.
enum DeviceScreenType {
  mobile,
  tablet,
  desktop,
  largeDesktop,
}

/// Centralized responsive breakpoints for the portfolio.
///
/// - Mobile: < 600px
/// - Tablet: 600px – 1024px
/// - Desktop: > 1024px
/// - Large Desktop: > 1440px
abstract final class Breakpoints {
  static const double mobileMax = 600.0;
  static const double tabletMax = 1024.0;
  static const double largeDesktopMin = 1440.0;

  static DeviceScreenType fromWidth(double width) {
    if (width < mobileMax) return DeviceScreenType.mobile;
    if (width <= tabletMax) return DeviceScreenType.tablet;
    if (width <= largeDesktopMin) return DeviceScreenType.desktop;
    return DeviceScreenType.largeDesktop;
  }

  static bool isMobile(double width) => width < mobileMax;
  static bool isTablet(double width) => width >= mobileMax && width <= tabletMax;
  static bool isDesktop(double width) => width > tabletMax;
  static bool isLargeDesktop(double width) => width > largeDesktopMin;
}

/// Convenience [BuildContext] getters for responsive queries.
extension ResponsiveContextX on BuildContext {
  double get screenWidth => MediaQuery.sizeOf(this).width;
  double get screenHeight => MediaQuery.sizeOf(this).height;
  DeviceScreenType get deviceType => Breakpoints.fromWidth(screenWidth);

  bool get isMobile => Breakpoints.isMobile(screenWidth);
  bool get isTablet => Breakpoints.isTablet(screenWidth);
  bool get isDesktop => Breakpoints.isDesktop(screenWidth);
  bool get isLargeDesktop => Breakpoints.isLargeDesktop(screenWidth);
}
