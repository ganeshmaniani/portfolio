import 'package:flutter/material.dart';

/// Represents an individual skill with proficiency score and icon.
@immutable
class SkillItem {
  const SkillItem({
    required this.name,
    required this.proficiency,
    this.icon,
  });

  final String name;
  final double proficiency;
  final IconData? icon;
}

/// Logical grouping of related skills (e.g., State Management, APIs).
@immutable
class SkillCategory {
  const SkillCategory({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.accentColor,
    required this.skills,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color accentColor;
  final List<SkillItem> skills;
}
