import 'package:flutter/material.dart';

/// Application-wide layout, spacing, asset, and duration constants.
///
/// Built around an 8px baseline spacing grid.
abstract final class AppConstants {
  static const String appTitle = 'Sudalai Ganesh M | Flutter Developer';
  static const String ownerInitials = 'SG';

  static const double maxContentWidth = 1200.0;
  static const double minTouchTarget = 48.0;
  static const double navbarHeightDesktop = 76.0;
  static const double navbarHeightMobile = 64.0;

  static const String profileImageAsset =
      'assets/images/profile_cutout.png';
  static const String projectPlaceholderAsset =
      'assets/projects/project_placeholder.png';
  static const String resumePdfAsset =
      'assets/resume/Sudalai_Ganesh_M_Resume.pdf';
  static const String resumeDownloadFileName =
      'Sudalai_Ganesh_M_Flutter_Resume.pdf';
}

/// Consistent 8px-grid spacing tokens.
abstract final class AppSpacing {
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 16.0;
  static const double lg = 24.0;
  static const double xl = 32.0;
  static const double xxl = 48.0;
  static const double xxxl = 64.0;
  static const double sectionVerticalDesktop = 88.0;
  static const double sectionVerticalMobile = 56.0;
}

/// Consistent border-radius tokens.
abstract final class AppRadii {
  static const double sm = 8.0;
  static const double md = 12.0;
  static const double lg = 16.0;
  static const double xl = 24.0;
  static const double pill = 999.0;
}

/// Standard animation durations and curves.
abstract final class AppDurations {
  static const Duration fast = Duration(milliseconds: 180);
  static const Duration medium = Duration(milliseconds: 320);
  static const Duration slow = Duration(milliseconds: 520);
  static const Duration scroll = Duration(milliseconds: 650);
  static const Curve defaultCurve = Curves.easeOutCubic;
}
