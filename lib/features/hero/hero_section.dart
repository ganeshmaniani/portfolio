import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../core/constants/app_constants.dart';
import '../../core/responsive/breakpoints.dart';
import '../../core/responsive/responsive_typography.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/resume_helper.dart';
import '../../core/utils/url_helper.dart';
import '../../core/widgets/custom_button.dart';
import '../../core/widgets/section_wrapper.dart';
import '../../core/widgets/social_icon_button.dart';
import '../../data/portfolio_data.dart';
import 'hero_avatar.dart';
import 'typewriter_text.dart';

/// Figma-aligned Hero section with staggered entrance reveal, animated stat
/// counters, circular social buttons, Hire Me + Download CV CTAs, and floating portrait.
class HeroSection extends StatefulWidget {
  const HeroSection({
    super.key,
    required this.sectionKey,
    required this.onVisibilityChanged,
    required this.onViewProjects,
    required this.onContactMe,
  });

  final GlobalKey sectionKey;
  final ValueChanged<double> onVisibilityChanged;
  final VoidCallback onViewProjects;
  final VoidCallback onContactMe;

  @override
  State<HeroSection> createState() => _HeroSectionState();
}

class _HeroSectionState extends State<HeroSection>
    with SingleTickerProviderStateMixin {
  late final AnimationController _entranceController;
  bool _downloadingResume = false;

  @override
  void initState() {
    super.initState();
    _entranceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 950),
    )..forward();
  }

  @override
  void dispose() {
    _entranceController.dispose();
    super.dispose();
  }

  Future<void> _handleDownloadResume() async {
    setState(() => _downloadingResume = true);
    final ok = await ResumeHelper.downloadResume();
    if (!mounted) return;
    setState(() => _downloadingResume = false);

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            ok
                ? 'Downloading ${AppConstants.resumeDownloadFileName}...'
                : 'Resume asset unavailable right now.',
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = context.isDesktop;

    return Stack(
      children: [
        Positioned.fill(
          child: IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: isDesktop
                      ? const Alignment(-0.55, -0.1)
                      : const Alignment(0.0, -0.5),
                  radius: 0.95,
                  colors: [
                    context.tokens.heroGlow,
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
        ),
        SectionWrapper(
          sectionId: 'home',
          sectionKey: widget.sectionKey,
          onVisibilityChanged: widget.onVisibilityChanged,
          verticalPadding: isDesktop ? 52 : 32,
          child: isDesktop
              ? Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      flex: 6,
                      child: _HeroCopyColumn(
                        centered: false,
                        entranceController: _entranceController,
                        downloadingResume: _downloadingResume,
                        onDownloadResume: _handleDownloadResume,
                        onContactMe: widget.onContactMe,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.xl),
                    const Expanded(
                      flex: 5,
                      child: Center(child: HeroAvatar()),
                    ),
                  ],
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    _HeroCopyColumn(
                      centered: true,
                      entranceController: _entranceController,
                      downloadingResume: _downloadingResume,
                      onDownloadResume: _handleDownloadResume,
                      onContactMe: widget.onContactMe,
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    const HeroAvatar(),
                  ],
                ),
        ),
      ],
    );
  }
}

class _HeroCopyColumn extends StatelessWidget {
  const _HeroCopyColumn({
    required this.centered,
    required this.entranceController,
    required this.downloadingResume,
    required this.onDownloadResume,
    required this.onContactMe,
  });

  final bool centered;
  final AnimationController entranceController;
  final bool downloadingResume;
  final VoidCallback onDownloadResume;
  final VoidCallback onContactMe;

  @override
  Widget build(BuildContext context) {
    final owner = PortfolioData.owner;
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final align =
        centered ? CrossAxisAlignment.center : CrossAxisAlignment.start;
    final textAlign = centered ? TextAlign.center : TextAlign.start;
    final wrapAlign = centered ? WrapAlignment.center : WrapAlignment.start;

    return Column(
      crossAxisAlignment: align,
      children: [
        _StaggeredSlot(
          controller: entranceController,
          begin: 0.0,
          end: 0.40,
          child: Text(
            'Hi I am',
            textAlign: textAlign,
            style: textTheme.titleLarge?.copyWith(
              fontSize: ResponsiveTypography.fluid(context, min: 18, max: 24),
              color:
                  isDark ? AppColors.darkTextMuted : context.tokens.mutedText,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        _StaggeredSlot(
          controller: entranceController,
          begin: 0.10,
          end: 0.52,
          child: Text(
            owner.name,
            textAlign: textAlign,
            style: textTheme.headlineSmall?.copyWith(
              fontSize: ResponsiveTypography.fluid(context, min: 22, max: 28),
              color: isDark
                  ? AppColors.darkTextSecondary
                  : Theme.of(context).colorScheme.onSurface,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        _StaggeredSlot(
          controller: entranceController,
          begin: 0.20,
          end: 0.65,
          child: HeroTypewriterText(
            roles: owner.typingRoles,
            textAlign: textAlign,
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        _StaggeredSlot(
          controller: entranceController,
          begin: 0.30,
          end: 0.75,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 540),
            child: Text(
              owner.tagline,
              textAlign: textAlign,
              style: textTheme.bodyLarge?.copyWith(
                fontSize: ResponsiveTypography.bodyLarge(context),
              ),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.md + 4),
        _StaggeredSlot(
          controller: entranceController,
          begin: 0.40,
          end: 0.85,
          child: Wrap(
            alignment: wrapAlign,
            spacing: AppSpacing.sm + 4,
            runSpacing: AppSpacing.sm,
            children: [
              SocialIconButton(
                faIcon: FontAwesomeIcons.github,
                tooltip: 'GitHub — ${owner.githubUrl}',
                onPressed: () => UrlHelper.openUrl(
                  owner.githubUrl,
                  context: context,
                ),
              ),
              SocialIconButton(
                faIcon: FontAwesomeIcons.linkedinIn,
                tooltip: 'LinkedIn — ${owner.linkedInUrl}',
                onPressed: () => UrlHelper.openUrl(
                  owner.linkedInUrl,
                  context: context,
                ),
              ),
              SocialIconButton(
                icon: Icons.email_outlined,
                tooltip: 'Email — ${owner.email}',
                onPressed: () => UrlHelper.openEmail(
                  email: owner.email,
                  subject: 'Hello Sudalai Ganesh — Portfolio Inquiry',
                  context: context,
                ),
              ),
              SocialIconButton(
                icon: Icons.phone_outlined,
                tooltip: 'Phone — ${owner.phone}',
                onPressed: () => UrlHelper.callPhone(
                  owner.phone,
                  context: context,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        _StaggeredSlot(
          controller: entranceController,
          begin: 0.48,
          end: 0.92,
          child: Wrap(
            alignment: wrapAlign,
            spacing: AppSpacing.lg,
            runSpacing: AppSpacing.md,
            children: [
              CustomButton(
                label: 'Hire Me',
                onPressed: onContactMe,
                tooltip: 'Jump to contact form',
              ),
              CustomButton(
                label: 'Download CV',
                variant: CustomButtonVariant.outlined,
                isLoading: downloadingResume,
                onPressed: onDownloadResume,
                tooltip: 'Download PDF resume',
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.xxl),
        _StaggeredSlot(
          controller: entranceController,
          begin: 0.58,
          end: 1.0,
          child: _FigmaHeroStatsBar(centered: centered),
        ),
      ],
    );
  }
}

class _StaggeredSlot extends StatelessWidget {
  const _StaggeredSlot({
    required this.controller,
    required this.begin,
    required this.end,
    required this.child,
  });

  final AnimationController controller;
  final double begin;
  final double end;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final animation = CurvedAnimation(
      parent: controller,
      curve: Interval(begin, end, curve: Curves.easeOutCubic),
    );

    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) {
        final t = animation.value;
        return Opacity(
          opacity: t,
          child: Transform.translate(
            offset: Offset(0, (1.0 - t) * 18),
            child: child,
          ),
        );
      },
      child: child,
    );
  }
}

class _FigmaHeroStatsBar extends StatelessWidget {
  const _FigmaHeroStatsBar({required this.centered});

  final bool centered;

  @override
  Widget build(BuildContext context) {
    final stats = PortfolioData.owner.stats;
    final tokens = context.tokens;
    final textTheme = Theme.of(context).textTheme;
    final isMobile = context.isMobile;
    final dividerColor = Theme.of(context).brightness == Brightness.dark
        ? AppColors.darkTextSecondary.withValues(alpha: 0.45)
        : tokens.border;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? AppSpacing.md : AppSpacing.lg,
        vertical: isMobile ? AppSpacing.md : AppSpacing.lg - 4,
      ),
      decoration: BoxDecoration(
        color: tokens.cardBackground,
        borderRadius: BorderRadius.circular(AppRadii.sm),
        border: Border.all(color: tokens.border),
      ),
      child: isMobile
          ? Wrap(
              alignment: WrapAlignment.center,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: AppSpacing.lg,
              runSpacing: AppSpacing.md,
              children: [
                for (final stat in stats)
                  _StatEntry(
                    value: stat.value,
                    label: stat.label,
                    textTheme: textTheme,
                    tokens: tokens,
                  ),
              ],
            )
          : Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (int i = 0; i < stats.length; i++) ...[
                  Flexible(
                    child: Container(
                      padding: EdgeInsets.only(
                        right: i < stats.length - 1 ? AppSpacing.md + 4 : 0,
                        left: i > 0 ? AppSpacing.md + 4 : 0,
                      ),
                      decoration: BoxDecoration(
                        border: i < stats.length - 1
                            ? Border(right: BorderSide(color: dividerColor))
                            : null,
                      ),
                      child: _StatEntry(
                        value: stats[i].value,
                        label: stats[i].label,
                        textTheme: textTheme,
                        tokens: tokens,
                      ),
                    ),
                  ),
                ],
              ],
            ),
    );
  }
}

class _StatEntry extends StatelessWidget {
  const _StatEntry({
    required this.value,
    required this.label,
    required this.textTheme,
    required this.tokens,
  });

  final String value;
  final String label;
  final TextTheme textTheme;
  final PortfolioThemeTokens tokens;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        _AnimatedStatNumber(
          rawValue: value,
          style: textTheme.headlineSmall?.copyWith(
            color: AppColors.primary,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: textTheme.titleSmall?.copyWith(
            color: tokens.softText,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

class _AnimatedStatNumber extends StatelessWidget {
  const _AnimatedStatNumber({
    required this.rawValue,
    required this.style,
  });

  final String rawValue;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final match = RegExp(r'^(\d+)(.*)$').firstMatch(rawValue.trim());
    if (match == null) {
      return Text(rawValue, style: style);
    }
    final target = int.tryParse(match.group(1) ?? '') ?? 0;
    final suffix = match.group(2) ?? '';

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: target.toDouble()),
      duration: const Duration(milliseconds: 900),
      curve: Curves.easeOutCubic,
      builder: (context, value, _) {
        return Text('${value.round()}$suffix', style: style);
      },
    );
  }
}
