import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';
import '../../core/responsive/breakpoints.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/hover_scale_card.dart';
import '../../core/widgets/scroll_reveal.dart';
import '../../core/widgets/section_header.dart';
import '../../core/widgets/section_wrapper.dart';
import '../../data/models/skill_model.dart';
import '../../data/portfolio_data.dart';

/// Figma-aligned Services & Capabilities section (3x2 desktop, 2x3 tablet, 1-col mobile)
/// with hover lift, orange border glow, and animated icon pop.
class SkillsSection extends StatelessWidget {
  const SkillsSection({
    super.key,
    required this.sectionKey,
    required this.onVisibilityChanged,
  });

  final GlobalKey sectionKey;
  final ValueChanged<double> onVisibilityChanged;

  @override
  Widget build(BuildContext context) {
    final categories = PortfolioData.skillCategories;

    return SectionWrapper(
      sectionId: 'skills',
      sectionKey: sectionKey,
      onVisibilityChanged: onVisibilityChanged,
      child: ScrollReveal(
        revealKey: const ValueKey('reveal-skills'),
        child: Column(
          children: [
            const SectionHeader(
              eyebrow: 'Services',
              title: 'Services & Capabilities',
              subtitle:
                  'End-to-end Flutter engineering across mobile, desktop, state management, REST/GraphQL APIs, and offline databases.',
            ),
            const SizedBox(height: AppSpacing.xxl),
            LayoutBuilder(
              builder: (context, constraints) {
                final width = context.screenWidth;
                final columns = width > Breakpoints.tabletMax
                    ? 3
                    : width >= Breakpoints.mobileMax
                        ? 2
                        : 1;
                const spacing = AppSpacing.lg;
                final cardWidth =
                    (constraints.maxWidth - spacing * (columns - 1)) / columns;

                return Wrap(
                  spacing: spacing,
                  runSpacing: spacing,
                  children: [
                    for (final category in categories)
                      SizedBox(
                        width: cardWidth,
                        child: _ServiceCard(category: category),
                      ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _ServiceCard extends StatefulWidget {
  const _ServiceCard({required this.category});

  final SkillCategory category;

  @override
  State<_ServiceCard> createState() => _ServiceCardState();
}

class _ServiceCardState extends State<_ServiceCard> {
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
    final canHover = _supportsHover(context);

    Widget card = HoverScaleCard(
      borderRadius: AppRadii.xl,
      liftY: -5.0,
      padding: EdgeInsets.all(context.isMobile ? AppSpacing.lg : AppSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          AnimatedScale(
            scale: canHover && _hovered ? 1.10 : 1.0,
            duration: AppDurations.fast,
            curve: AppDurations.defaultCurve,
            child: AnimatedContainer(
              duration: AppDurations.fast,
              width: 68,
              height: 68,
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(
                  alpha: canHover && _hovered ? 0.18 : 0.10,
                ),
                borderRadius: BorderRadius.circular(AppRadii.lg),
              ),
              child: Icon(
                widget.category.icon,
                color: AppColors.primary,
                size: 38,
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            widget.category.title,
            textAlign: TextAlign.center,
            style: textTheme.titleLarge?.copyWith(
              color: AppColors.primary,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: AppSpacing.sm + 4),
          Text(
            widget.category.subtitle,
            textAlign: TextAlign.center,
            style: textTheme.bodyMedium?.copyWith(
              color: tokens.mutedText,
              height: 1.55,
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: [
              for (final skill in widget.category.skills)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.sm + 4,
                    vertical: AppSpacing.xs + 2,
                  ),
                  decoration: BoxDecoration(
                    color: tokens.subtleSurface,
                    borderRadius: BorderRadius.circular(AppRadii.sm),
                    border: Border.all(color: tokens.border),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (skill.icon != null) ...[
                        Icon(skill.icon, size: 14, color: AppColors.primary),
                        const SizedBox(width: 6),
                      ],
                      Text(
                        skill.name,
                        style: textTheme.labelMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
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
