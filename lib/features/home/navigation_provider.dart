import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Ordered sections matching the Figma navigation hierarchy.
enum PortfolioSection {
  home('Home', Icons.home_rounded),
  skills('Services', Icons.design_services_rounded),
  about('About me', Icons.person_outline_rounded),
  experience('Experience', Icons.work_outline_rounded),
  projects('Portfolio', Icons.apps_rounded),
  education('Education', Icons.school_outlined),
  contact('Contact me', Icons.mail_outline_rounded);

  const PortfolioSection(this.label, this.icon);
  final String label;
  final IconData icon;
}

class ActiveSectionNotifier extends Notifier<PortfolioSection> {
  @override
  PortfolioSection build() => PortfolioSection.home;

  void setSection(PortfolioSection section) {
    if (state != section) {
      state = section;
    }
  }
}

final activeSectionProvider =
    NotifierProvider<ActiveSectionNotifier, PortfolioSection>(
  ActiveSectionNotifier.new,
);

class ShowBackToTopNotifier extends Notifier<bool> {
  @override
  bool build() => false;

  void setVisible(bool visible) {
    if (state != visible) {
      state = visible;
    }
  }
}

final showBackToTopProvider =
    NotifierProvider<ShowBackToTopNotifier, bool>(
  ShowBackToTopNotifier.new,
);

class ScrollProgressNotifier extends Notifier<double> {
  @override
  double build() => 0.0;

  void setProgress(double value) {
    final clamped = value.clamp(0.0, 1.0);
    if ((state - clamped).abs() >= 0.005) {
      state = clamped;
    }
  }
}

final scrollProgressProvider =
    NotifierProvider<ScrollProgressNotifier, double>(
  ScrollProgressNotifier.new,
);
