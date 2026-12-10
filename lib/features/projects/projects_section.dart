import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/constants/app_constants.dart';
import '../../core/responsive/breakpoints.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/custom_cursor_overlay.dart';
import '../../core/widgets/scroll_reveal.dart';
import '../../core/widgets/section_header.dart';
import '../../core/widgets/section_wrapper.dart';
import '../../data/models/project_model.dart';
import '../../data/portfolio_data.dart';
import 'project_card.dart';
import 'project_detail_modal.dart';
import 'projects_filter_provider.dart';

/// Figma-aligned Portfolio section with animated filter transitions,
/// custom-cursor hover feedback, and 3/2/1-column showcase cards.
class ProjectsSection extends ConsumerWidget {
  const ProjectsSection({
    super.key,
    required this.sectionKey,
    required this.onVisibilityChanged,
  });

  final GlobalKey sectionKey;
  final ValueChanged<double> onVisibilityChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedFilter = ref.watch(projectFilterProvider);
    final projects = ref.watch(filteredProjectsProvider);

    return SectionWrapper(
      sectionId: 'projects',
      sectionKey: sectionKey,
      onVisibilityChanged: onVisibilityChanged,
      child: ScrollReveal(
        revealKey: const ValueKey('reveal-projects'),
        child: Column(
          children: [
            const SectionHeader(
              eyebrow: 'Portfolio',
              title: 'Portfolio',
              subtitle:
                  '17+ production Flutter applications across mobile & Windows desktop. Filter by company or domain and tap any card to explore.',
            ),
            const SizedBox(height: AppSpacing.xl),
            Wrap(
              alignment: WrapAlignment.center,
              spacing: AppSpacing.md,
              runSpacing: AppSpacing.md,
              children: [
                for (final filter in ProjectFilter.values)
                  _FilterChipButton(
                    filter: filter,
                    count: PortfolioData.projects
                        .where((p) => p.matchesFilter(filter))
                        .length,
                    selected: selectedFilter == filter,
                    onTap: () => ref
                        .read(projectFilterProvider.notifier)
                        .selectFilter(filter),
                  ),
              ],
            ),
            const SizedBox(height: AppSpacing.xxl),
            AnimatedSwitcher(
              duration: AppDurations.medium,
              switchInCurve: AppDurations.defaultCurve,
              switchOutCurve: Curves.easeInCubic,
              transitionBuilder: (child, animation) => FadeTransition(
                opacity: animation,
                child: child,
              ),
              child: LayoutBuilder(
                key: ValueKey(selectedFilter),
                builder: (context, constraints) {
                  final width = context.screenWidth;
                  final columns = width > Breakpoints.tabletMax
                      ? 3
                      : width >= Breakpoints.mobileMax
                          ? 2
                          : 1;
                  const spacing = AppSpacing.lg;
                  final cardWidth =
                      (constraints.maxWidth - spacing * (columns - 1)) /
                          columns;
                  final cardHeight =
                      width < Breakpoints.mobileMax ? 380.0 : 420.0;

                  return Wrap(
                    spacing: spacing,
                    runSpacing: spacing,
                    children: [
                      for (final project in projects)
                        SizedBox(
                          width: cardWidth,
                          height: cardHeight,
                          child: RepaintBoundary(
                            child: ProjectCard(
                              key: ValueKey('project-${project.id}'),
                              project: project,
                              onTap: () =>
                                  showProjectDetailModal(context, project),
                            ),
                          ),
                        ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FilterChipButton extends StatelessWidget {
  const _FilterChipButton({
    required this.filter,
    required this.count,
    required this.selected,
    required this.onTap,
  });

  final ProjectFilter filter;
  final int count;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Semantics(
      button: true,
      selected: selected,
      label: 'Filter projects by ${filter.label}, $count projects',
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => CustomCursorOverlay.setHovering(context, true),
        onExit: (_) => CustomCursorOverlay.setHovering(context, false),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppRadii.sm),
          child: AnimatedContainer(
            duration: AppDurations.fast,
            constraints: const BoxConstraints(
              minHeight: AppConstants.minTouchTarget,
            ),
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.lg,
              vertical: AppSpacing.sm + 4,
            ),
            decoration: BoxDecoration(
              gradient: selected ? AppColors.brandGradient : null,
              color: selected ? null : tokens.subtleSurface,
              borderRadius: BorderRadius.circular(AppRadii.sm),
              border: Border.all(
                color: selected ? Colors.transparent : tokens.border,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  filter.label,
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        color: selected
                            ? Colors.white
                            : (isDark
                                ? const Color(0xFFC6C6C6)
                                : Theme.of(context).colorScheme.onSurface),
                        fontWeight: FontWeight.w700,
                      ),
                ),
                const SizedBox(width: AppSpacing.xs + 2),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                  decoration: BoxDecoration(
                    color: selected
                        ? Colors.white.withValues(alpha: 0.22)
                        : AppColors.primary.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(AppRadii.pill),
                  ),
                  child: Text(
                    '$count',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: selected ? Colors.white : AppColors.primary,
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
