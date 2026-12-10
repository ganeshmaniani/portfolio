import 'package:flutter/material.dart';

/// High-level profile and contact details for the portfolio owner.
@immutable
class OwnerProfile {
  const OwnerProfile({
    required this.name,
    required this.initials,
    required this.title,
    required this.typingRoles,
    required this.tagline,
    required this.location,
    required this.email,
    required this.phone,
    required this.linkedInUrl,
    required this.githubUrl,
    required this.summary,
    required this.stats,
    required this.domains,
  });

  final String name;
  final String initials;
  final String title;
  final List<String> typingRoles;
  final String tagline;
  final String location;
  final String email;
  final String phone;
  final String linkedInUrl;
  final String githubUrl;
  final String summary;
  final List<ProfileStat> stats;
  final List<String> domains;
}

@immutable
class ProfileStat {
  const ProfileStat({
    required this.value,
    required this.label,
    required this.subtitle,
    required this.icon,
  });

  final String value;
  final String label;
  final String subtitle;
  final IconData icon;
}
