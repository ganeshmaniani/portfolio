import 'package:flutter/foundation.dart';

/// Represents a work experience role for the vertical timeline.
@immutable
class Experience {
  const Experience({
    required this.company,
    required this.location,
    required this.role,
    required this.period,
    required this.isCurrent,
    required this.highlights,
    required this.techStack,
  });

  final String company;
  final String location;
  final String role;
  final String period;
  final bool isCurrent;
  final List<String> highlights;
  final List<String> techStack;
}
