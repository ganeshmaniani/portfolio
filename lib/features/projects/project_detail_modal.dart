import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../core/constants/app_constants.dart';
import '../../core/responsive/breakpoints.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/url_helper.dart';
import '../../core/widgets/custom_button.dart';
import '../../data/models/project_model.dart';

/// Opens a responsive detail view: bottom sheet on mobile, centered dialog on tablet/desktop.
Future<void> showProjectDetailModal(
  BuildContext context,
  Project project,
) {
  if (context.isMobile) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Theme.of(context).colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppRadii.xl),
        ),
      ),
      builder: (context) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.82,
        minChildSize: 0.5,
        maxChildSize: 0.94,
        builder: (context, scrollController) => SingleChildScrollView(
          controller: scrollController,
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: _ProjectModalBody(project: project),
        ),
      ),
    );
  }

  return showDialog<void>(
    context: context,
    builder: (context) => Dialog(
      backgroundColor: Theme.of(context).colorScheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadii.xl),
        side: BorderSide(color: context.tokens.border),
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 640, maxHeight: 720),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: _ProjectModalBody(project: project),
        ),
      ),
    ),
  );
}

class _ProjectModalBody extends StatelessWidget {
  const _ProjectModalBody({required this.project});

  final Project project;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final tokens = context.tokens;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: project.accentColor.withValues(alpha: 0.16),
                borderRadius: BorderRadius.circular(AppRadii.md),
                border: Border.all(
                  color: project.accentColor.withValues(alpha: 0.4),
                ),
              ),
              child: Icon(project.icon, color: project.accentColor, size: 26),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(project.title, style: textTheme.headlineSmall),
                  const SizedBox(height: 2),
                  Text(
                    '${project.company} • ${project.domainBadge}',
                    style: textTheme.bodyMedium?.copyWith(
                      color: colorScheme.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            IconButton(
              tooltip: 'Close',
              onPressed: () => Navigator.of(context).pop(),
              icon: const Icon(Icons.close_rounded),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.lg),
        if (project.imageAsset != null) ...[
          ClipRRect(
            borderRadius: BorderRadius.circular(AppRadii.lg),
            child: AspectRatio(
              aspectRatio: 16 / 9,
              child: Image(
                image: ResizeImage(
                  AssetImage(project.imageAsset!),
                  width: 1280,
                ),
                fit: BoxFit.cover,
                semanticLabel: '${project.title} full showcase banner',
                errorBuilder: (_, _, _) => const SizedBox.shrink(),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
        ],
        Text(
          project.fullDescription,
          style: textTheme.bodyLarge,
        ),
        const SizedBox(height: AppSpacing.lg),
        Text(
          'Key Highlights',
          style: textTheme.titleMedium,
        ),
        const SizedBox(height: AppSpacing.sm + 4),
        for (final item in project.highlights)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.sm),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.check_circle_rounded,
                  size: 18,
                  color: AppColors.secondary,
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Text(item, style: textTheme.bodyMedium),
                ),
              ],
            ),
          ),
        const SizedBox(height: AppSpacing.lg),
        Text(
          'Technology Stack',
          style: textTheme.titleMedium,
        ),
        const SizedBox(height: AppSpacing.sm + 4),
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: [
            for (final tech in project.techStack)
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.md - 4,
                  vertical: AppSpacing.xs + 2,
                ),
                decoration: BoxDecoration(
                  color: tokens.subtleSurface,
                  borderRadius: BorderRadius.circular(AppRadii.sm),
                  border: Border.all(color: tokens.border),
                ),
                child: Text(
                  tech,
                  style: textTheme.labelMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
          ],
        ),
        if (project.githubUrl != null || project.demoUrl != null) ...[
          const SizedBox(height: AppSpacing.xl),
          Wrap(
            spacing: AppSpacing.md,
            runSpacing: AppSpacing.md,
            children: [
              if (project.githubUrl != null)
                CustomButton(
                  label: 'View GitHub Profile',
                  faIcon: FontAwesomeIcons.github,
                  variant: CustomButtonVariant.secondary,
                  onPressed: () => UrlHelper.openUrl(
                    project.githubUrl!,
                    context: context,
                  ),
                ),
              if (project.demoUrl != null)
                CustomButton(
                  label: 'Live Demo',
                  icon: Icons.open_in_new_rounded,
                  onPressed: () => UrlHelper.openUrl(
                    project.demoUrl!,
                    context: context,
                  ),
                ),
            ],
          ),
        ],
      ],
    );
  }
}
