import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';
import '../../core/responsive/breakpoints.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/hover_scale_card.dart';
import '../../data/models/project_model.dart';

/// Figma-aligned project card featuring a 16:9 showcase banner with smooth hover
/// zoom above a structured footer bar with project title, category, description, and tech chips.
class ProjectCard extends StatefulWidget {
  const ProjectCard({
    super.key,
    required this.project,
    required this.onTap,
  });

  final Project project;
  final VoidCallback onTap;

  @override
  State<ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<ProjectCard> {
  bool _hovered = false;

  bool _supportsHover(BuildContext context) =>
      !context.isMobile &&
      (kIsWeb ||
          Theme.of(context).platform == TargetPlatform.windows ||
          Theme.of(context).platform == TargetPlatform.macOS ||
          Theme.of(context).platform == TargetPlatform.linux);

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final tokens = context.tokens;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final project = widget.project;
    final canHover = _supportsHover(context);

    Widget card = HoverScaleCard(
      onTap: widget.onTap,
      padding: EdgeInsets.zero,
      borderRadius: AppRadii.lg,
      semanticLabel: 'View details for ${project.title}',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _ProjectBanner(
            project: project,
            zoomed: canHover && _hovered,
          ),
          Expanded(
            child: Container(
              width: double.infinity,
              color: tokens.subtleSurface,
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          project.title,
                          style: textTheme.titleMedium?.copyWith(
                            color: isDark
                                ? const Color(0xFFE5E5E5)
                                : Theme.of(context).colorScheme.onSurface,
                            fontWeight: FontWeight.w700,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Text(
                        project.domainBadge,
                        style: textTheme.labelMedium?.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 3),
                  Text(
                    project.company,
                    style: textTheme.labelSmall?.copyWith(
                      color: tokens.mutedText,
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: AppSpacing.xs + 2),
                  Expanded(
                    child: Text(
                      project.shortDescription,
                      style: textTheme.bodyMedium?.copyWith(
                        fontSize: 13.0,
                        height: 1.45,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Wrap(
                    spacing: AppSpacing.xs + 2,
                    runSpacing: AppSpacing.xs + 2,
                    children: [
                      for (final tech in project.techStack.take(3))
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.sm,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: tokens.cardBackground,
                            borderRadius: BorderRadius.circular(AppRadii.sm),
                            border: Border.all(color: tokens.border),
                          ),
                          child: Text(
                            tech,
                            style: textTheme.labelSmall?.copyWith(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      if (project.techStack.length > 3)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.sm,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.primary.withValues(alpha: 0.16),
                            borderRadius: BorderRadius.circular(AppRadii.sm),
                          ),
                          child: Text(
                            '+${project.techStack.length - 3}',
                            style: textTheme.labelSmall?.copyWith(
                              fontSize: 11,
                              color: AppColors.primary,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );

    if (canHover) {
      card = MouseRegion(
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: card,
      );
    }

    return card;
  }
}

class _ProjectBanner extends StatelessWidget {
  const _ProjectBanner({
    required this.project,
    required this.zoomed,
  });

  final Project project;
  final bool zoomed;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 16 / 9,
      child: ClipRect(
        child: AnimatedScale(
          scale: zoomed ? 1.06 : 1.0,
          duration: AppDurations.medium,
          curve: AppDurations.defaultCurve,
          child: project.imageAsset != null
              ? Image(
                  image: ResizeImage(
                    AssetImage(project.imageAsset!),
                    width: 480,
                  ),
                  fit: BoxFit.cover,
                  gaplessPlayback: true,
                  semanticLabel: '${project.title} showcase banner',
                  errorBuilder: (_, _, _) =>
                      _FallbackGradientBanner(project: project),
                )
              : _FallbackGradientBanner(project: project),
        ),
      ),
    );
  }
}

class _FallbackGradientBanner extends StatelessWidget {
  const _FallbackGradientBanner({required this.project});

  final Project project;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.primary.withValues(alpha: 0.28),
            AppColors.primaryDark.withValues(alpha: 0.10),
          ],
        ),
      ),
      child: Center(
        child: Icon(
          project.icon,
          color: AppColors.primary,
          size: 40,
        ),
      ),
    );
  }
}
