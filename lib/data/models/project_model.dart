import 'package:flutter/material.dart';

/// Supported filter chips for the projects showcase.
enum ProjectFilter {
  all('All'),
  wenoxo('Wenoxo'),
  vingreen('Vingreen'),
  ecommerce('E-commerce'),
  fintech('Fintech'),
  logistics('Logistics'),
  utility('Utility');

  const ProjectFilter(this.label);
  final String label;
}

/// Strongly typed project model powering the filterable grid and detail modal.
@immutable
class Project {
  const Project({
    required this.id,
    required this.title,
    required this.company,
    required this.shortDescription,
    required this.fullDescription,
    required this.techStack,
    required this.filters,
    required this.domainBadge,
    required this.icon,
    required this.accentColor,
    required this.highlights,
    this.imageAsset,
    this.githubUrl,
    this.demoUrl,
  });

  final String id;
  final String title;
  final String company;
  final String shortDescription;
  final String fullDescription;
  final List<String> techStack;
  final List<ProjectFilter> filters;
  final String domainBadge;
  final IconData icon;
  final Color accentColor;
  final List<String> highlights;
  final String? imageAsset;
  final String? githubUrl;
  final String? demoUrl;

  bool matchesFilter(ProjectFilter filter) {
    if (filter == ProjectFilter.all) return true;
    return filters.contains(filter);
  }
}
