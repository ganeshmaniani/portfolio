import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/models/project_model.dart';
import '../../data/portfolio_data.dart';

class ProjectFilterNotifier extends Notifier<ProjectFilter> {
  @override
  ProjectFilter build() => ProjectFilter.all;

  void selectFilter(ProjectFilter filter) {
    if (state != filter) {
      state = filter;
    }
  }
}

final projectFilterProvider =
    NotifierProvider<ProjectFilterNotifier, ProjectFilter>(
  ProjectFilterNotifier.new,
);

final filteredProjectsProvider = Provider<List<Project>>((ref) {
  final activeFilter = ref.watch(projectFilterProvider);
  return PortfolioData.projects
      .where((project) => project.matchesFilter(activeFilter))
      .toList(growable: false);
});
