import 'package:flutter/material.dart';

/// Fluid typography helper that interpolates font sizes smoothly
/// across viewport widths from 320px up to 1440px+.
abstract final class ResponsiveTypography {
  static double fluid(
    BuildContext context, {
    required double min,
    required double max,
    double minWidth = 320.0,
    double maxWidth = 1440.0,
  }) {
    final width = MediaQuery.sizeOf(context).width;
    final t = ((width - minWidth) / (maxWidth - minWidth)).clamp(0.0, 1.0);
    return min + (max - min) * t;
  }

  static double displayHero(BuildContext context) =>
      fluid(context, min: 30, max: 56);

  static double sectionTitle(BuildContext context) =>
      fluid(context, min: 24, max: 38);

  static double sectionSubtitle(BuildContext context) =>
      fluid(context, min: 14, max: 17);

  static double cardTitle(BuildContext context) =>
      fluid(context, min: 17, max: 20);

  static double bodyLarge(BuildContext context) =>
      fluid(context, min: 15, max: 17);

  static double bodyRegular(BuildContext context) =>
      fluid(context, min: 13.5, max: 15);
}
