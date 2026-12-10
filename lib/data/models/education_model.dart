import 'package:flutter/material.dart';

/// Academic degree or schooling milestone.
@immutable
class Education {
  const Education({
    required this.degree,
    required this.period,
    required this.institution,
    required this.university,
    required this.score,
    required this.icon,
  });

  final String degree;
  final String period;
  final String institution;
  final String university;
  final String score;
  final IconData icon;
}

/// Technical certification entry.
@immutable
class Certification {
  const Certification({
    required this.title,
    required this.issuer,
    required this.description,
    required this.icon,
  });

  final String title;
  final String issuer;
  final String description;
  final IconData icon;
}
