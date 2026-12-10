import 'package:flutter/material.dart';
import 'package:visibility_detector/visibility_detector.dart';

import '../../core/constants/app_constants.dart';
import '../../core/responsive/breakpoints.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/hover_scale_card.dart';
import '../../core/widgets/scroll_reveal.dart';
import '../../core/widgets/section_header.dart';
import '../../core/widgets/section_wrapper.dart';
import '../../data/models/experience_model.dart';
import '../../data/portfolio_data.dart';

/// Experience section featuring a centered timeline on desktop and left-aligned
/// timeline on mobile/tablet with pulsing current-role node and card slide reveal.
class ExperienceSection extends StatelessWidget {
  const ExperienceSection({
    super.key,
    required this.sectionKey,
    required this.onVisibilityChanged,
  });

  final GlobalKey sectionKey;
  final ValueChanged<double> onVisibilityChanged;

  @override
  Widget build(BuildContext context) {
    final experiences = PortfolioData.experiences;
    final isDesktop = context.isDesktop;

    return SectionWrapper(
      sectionId: 'experience',
      sectionKey: sectionKey,
      onVisibilityChanged: onVisibilityChanged,
      alternateBackground: true,
      child: ScrollReveal(
        revealKey: const ValueKey('reveal-experience'),
        child: Column(
          children: [
            const SectionHeader(
              eyebrow: 'Experience',
              title: 'Experience',
              subtitle:
                  '3+ years delivering production cross-platform mobile and desktop software across agile engineering teams.',
            ),
            const SizedBox(height: AppSpacing.xxl),
            for (int i = 0; i < experiences.length; i++)
              _TimelineEntry(
                experience: experiences[i],
                index: i,
                isLast: i == experiences.length - 1,
                isDesktopCentered: isDesktop,
              ),
          ],
        ),
      ),
    );
  }
}

class _TimelineEntry extends StatefulWidget {
  const _TimelineEntry({
    required this.experience,
    required this.index,
    required this.isLast,
    required this.isDesktopCentered,
  });

  final Experience experience;
  final int index;
  final bool isLast;
  final bool isDesktopCentered;

  @override
  State<_TimelineEntry> createState() => _TimelineEntryState();
}

class _TimelineEntryState extends State<_TimelineEntry> {
  bool _revealed = false;

  @override
  Widget build(BuildContext context) {
    final alignLeft = widget.index.isEven;
    final slideOffset = widget.isDesktopCentered
        ? Offset(alignLeft ? -0.05 : 0.05, 0)
        : const Offset(0, 0.05);

    Widget wrapReveal(Widget child) {
      return VisibilityDetector(
        key: ValueKey('exp-entry-${widget.index}'),
        onVisibilityChanged: (info) {
          if (!_revealed &&
              mounted &&
              (info.visibleFraction > 0.02 || info.visibleBounds.height > 20)) {
            setState(() => _revealed = true);
          }
        },
        child: AnimatedSlide(
          offset: _revealed ? Offset.zero : slideOffset,
          duration: AppDurations.slow,
          curve: AppDurations.defaultCurve,
          child: AnimatedOpacity(
            opacity: _revealed ? 1.0 : 0.0,
            duration: AppDurations.slow,
            curve: AppDurations.defaultCurve,
            child: child,
          ),
        ),
      );
    }

    if (!widget.isDesktopCentered) {
      return wrapReveal(
        Stack(
          children: [
            Positioned(
              top: 0,
              bottom: 0,
              left: 0,
              width: 32,
              child: _TimelineRail(
                isCurrent: widget.experience.isCurrent,
                isLast: widget.isLast,
              ),
            ),
            Padding(
              padding: EdgeInsets.only(
                left: 32 + AppSpacing.md,
                bottom: widget.isLast ? 0 : AppSpacing.xl,
              ),
              child: _ExperienceCard(experience: widget.experience),
            ),
          ],
        ),
      );
    }

    return wrapReveal(
      Stack(
        alignment: Alignment.topCenter,
        children: [
          Positioned(
            top: 0,
            bottom: 0,
            width: 44,
            child: _TimelineRail(
              isCurrent: widget.experience.isCurrent,
              isLast: widget.isLast,
            ),
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: alignLeft
                    ? Padding(
                        padding: EdgeInsets.only(
                          right: AppSpacing.xl + 22,
                          bottom: widget.isLast ? 0 : AppSpacing.xxl,
                        ),
                        child: _ExperienceCard(experience: widget.experience),
                      )
                    : const SizedBox.shrink(),
              ),
              Expanded(
                child: !alignLeft
                    ? Padding(
                        padding: EdgeInsets.only(
                          left: AppSpacing.xl + 22,
                          bottom: widget.isLast ? 0 : AppSpacing.xxl,
                        ),
                        child: _ExperienceCard(experience: widget.experience),
                      )
                    : const SizedBox.shrink(),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TimelineRail extends StatefulWidget {
  const _TimelineRail({
    required this.isCurrent,
    required this.isLast,
  });

  final bool isCurrent;
  final bool isLast;

  @override
  State<_TimelineRail> createState() => _TimelineRailState();
}

class _TimelineRailState extends State<_TimelineRail>
    with SingleTickerProviderStateMixin {
  AnimationController? _pulseController;

  @override
  void initState() {
    super.initState();
    if (widget.isCurrent) {
      _pulseController = AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 1800),
      )..repeat();
    }
  }

  @override
  void dispose() {
    _pulseController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final tokens = context.tokens;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(top: AppSpacing.md),
          child: SizedBox(
            width: 36,
            height: 36,
            child: Stack(
              alignment: Alignment.center,
              children: [
                if (widget.isCurrent && _pulseController != null)
                  RepaintBoundary(
                    child: AnimatedBuilder(
                      animation: _pulseController!,
                      builder: (context, _) {
                        final t = _pulseController!.value;
                        return Container(
                          width: 22 + t * 14,
                          height: 22 + t * 14,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.primary.withValues(
                              alpha: (1.0 - t) * 0.38,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                Container(
                  width: 22,
                  height: 22,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: widget.isCurrent ? AppColors.brandGradient : null,
                    color: widget.isCurrent ? null : tokens.cardBackground,
                    border: Border.all(
                      color: widget.isCurrent
                          ? Colors.transparent
                          : colorScheme.primary,
                      width: 2.5,
                    ),
                    boxShadow: widget.isCurrent
                        ? [
                            BoxShadow(
                              color:
                                  colorScheme.primary.withValues(alpha: 0.35),
                              blurRadius: 12,
                            ),
                          ]
                        : null,
                  ),
                  child: Center(
                    child: Container(
                      width: 7,
                      height: 7,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: widget.isCurrent
                            ? Colors.white
                            : colorScheme.primary,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        if (!widget.isLast)
          Expanded(
            child: Container(
              width: 2,
              margin: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    colorScheme.primary.withValues(alpha: 0.6),
                    tokens.border,
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _ExperienceCard extends StatelessWidget {
  const _ExperienceCard({required this.experience});

  final Experience experience;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final tokens = context.tokens;

    return HoverScaleCard(
      padding:
          EdgeInsets.all(context.isMobile ? AppSpacing.md + 4 : AppSpacing.lg),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.sm + 4,
                  vertical: AppSpacing.xs,
                ),
                decoration: BoxDecoration(
                  color: experience.isCurrent
                      ? AppColors.secondary.withValues(alpha: 0.14)
                      : colorScheme.primary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(AppRadii.pill),
                ),
                child: Text(
                  experience.period,
                  style: textTheme.labelSmall?.copyWith(
                    color: experience.isCurrent
                        ? AppColors.secondary
                        : colorScheme.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              if (experience.isCurrent)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.sm + 2,
                    vertical: AppSpacing.xs,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.success.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(AppRadii.pill),
                  ),
                  child: Text(
                    'Current Role',
                    style: textTheme.labelSmall?.copyWith(
                      color: AppColors.success,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            experience.role,
            style: textTheme.titleLarge,
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Icon(
                Icons.business_rounded,
                size: 16,
                color: colorScheme.primary,
              ),
              const SizedBox(width: AppSpacing.xs + 2),
              Flexible(
                child: Text(
                  '${experience.company} • ${experience.location}',
                  style: textTheme.titleSmall?.copyWith(
                    color: tokens.mutedText,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          for (final point in experience.highlights)
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Icon(
                      Icons.arrow_right_rounded,
                      size: 18,
                      color: colorScheme.primary,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.xs),
                  Expanded(
                    child: Text(
                      point,
                      style: textTheme.bodyMedium,
                    ),
                  ),
                ],
              ),
            ),
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: [
              for (final tech in experience.techStack)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.sm + 2,
                    vertical: AppSpacing.xs,
                  ),
                  decoration: BoxDecoration(
                    color: tokens.subtleSurface,
                    borderRadius: BorderRadius.circular(AppRadii.sm),
                    border: Border.all(color: tokens.border),
                  ),
                  child: Text(
                    tech,
                    style: textTheme.labelSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
