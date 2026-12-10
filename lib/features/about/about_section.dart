import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:visibility_detector/visibility_detector.dart';

import '../../core/constants/app_constants.dart';
import '../../core/responsive/breakpoints.dart';
import '../../core/responsive/responsive_typography.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/resume_helper.dart';
import '../../core/widgets/custom_button.dart';
import '../../core/widgets/scroll_reveal.dart';
import '../../core/widgets/section_header.dart';
import '../../core/widgets/section_wrapper.dart';
import '../../data/portfolio_data.dart';

/// Figma-aligned About Me section with arch-backed portrait cutout, bio + Download CV,
/// and scroll-triggered animated circular orange skill percentage gauges.
class AboutSection extends StatefulWidget {
  const AboutSection({
    super.key,
    required this.sectionKey,
    required this.onVisibilityChanged,
  });

  final GlobalKey sectionKey;
  final ValueChanged<double> onVisibilityChanged;

  @override
  State<AboutSection> createState() => _AboutSectionState();
}

class _AboutSectionState extends State<AboutSection> {
  bool _downloading = false;

  Future<void> _handleDownload() async {
    setState(() => _downloading = true);
    final ok = await ResumeHelper.downloadResume();
    if (!mounted) return;
    setState(() => _downloading = false);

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
    final owner = PortfolioData.owner;
    final isDesktop = context.isDesktop;

    return SectionWrapper(
      sectionId: 'about',
      sectionKey: widget.sectionKey,
      onVisibilityChanged: widget.onVisibilityChanged,
      child: ScrollReveal(
        revealKey: const ValueKey('reveal-about'),
        child: Column(
          children: [
            SectionHeader(
              eyebrow: 'About Me',
              title: 'About Me',
              subtitle: '${owner.title} • ${owner.location}',
            ),
            const SizedBox(height: AppSpacing.xxl),
            if (isDesktop)
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Expanded(
                    flex: 5,
                    child: Center(child: _AboutPortraitArch()),
                  ),
                  const SizedBox(width: AppSpacing.xxl),
                  Expanded(
                    flex: 6,
                    child: _AboutBioColumn(
                      centered: false,
                      downloading: _downloading,
                      onDownload: _handleDownload,
                    ),
                  ),
                ],
              )
            else ...[
              const Center(child: _AboutPortraitArch()),
              const SizedBox(height: AppSpacing.xl),
              _AboutBioColumn(
                centered: true,
                downloading: _downloading,
                onDownload: _handleDownload,
              ),
            ],
            const SizedBox(height: AppSpacing.xxxl),
            const _CircularSkillsRow(),
          ],
        ),
      ),
    );
  }
}

class _AboutPortraitArch extends StatelessWidget {
  const _AboutPortraitArch();

  @override
  Widget build(BuildContext context) {
    final width = context.isMobile ? 260.0 : 380.0;
    final height = width * 1.24;
    final archHeight = width * 1.02;
    final tokens = context.tokens;

    return SizedBox(
      width: width,
      height: height,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Container(
            width: width * 0.92,
            height: archHeight,
            decoration: BoxDecoration(
              color: tokens.portraitBackdrop,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(220),
                topRight: Radius.circular(220),
                bottomLeft: Radius.circular(12),
                bottomRight: Radius.circular(12),
              ),
            ),
          ),
          Positioned.fill(
            child: ClipRRect(
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(12),
                bottomRight: Radius.circular(12),
              ),
              child: Image(
                image: ResizeImage(
                  const AssetImage(AppConstants.profileImageAsset),
                  width: 380,
                ),
                fit: BoxFit.contain,
                alignment: Alignment.bottomCenter,
                semanticLabel: 'Sudalai Ganesh M About portrait',
                errorBuilder: (_, _, _) => const SizedBox.shrink(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AboutBioColumn extends StatelessWidget {
  const _AboutBioColumn({
    required this.centered,
    required this.downloading,
    required this.onDownload,
  });

  final bool centered;
  final bool downloading;
  final VoidCallback onDownload;

  @override
  Widget build(BuildContext context) {
    final owner = PortfolioData.owner;
    final textTheme = Theme.of(context).textTheme;
    final tokens = context.tokens;

    return Column(
      crossAxisAlignment:
          centered ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      children: [
        Text(
          owner.summary,
          textAlign: centered ? TextAlign.center : TextAlign.start,
          style: textTheme.bodyLarge?.copyWith(
            fontSize: ResponsiveTypography.fluid(context, min: 15, max: 18),
            height: 1.85,
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        Wrap(
          alignment: centered ? WrapAlignment.center : WrapAlignment.start,
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: [
            for (final domain in owner.domains)
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.md - 2,
                  vertical: AppSpacing.xs + 3,
                ),
                decoration: BoxDecoration(
                  color: tokens.cardBackground,
                  borderRadius: BorderRadius.circular(AppRadii.sm),
                  border: Border.all(color: tokens.border),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.check_circle_rounded,
                      size: 15,
                      color: AppColors.primary,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      domain,
                      style: textTheme.labelLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
        const SizedBox(height: AppSpacing.xl),
        CustomButton(
          label: 'Download CV',
          icon: Icons.download_rounded,
          isLoading: downloading,
          onPressed: onDownload,
          tooltip: 'Download PDF resume',
        ),
      ],
    );
  }
}

class _CircularSkillMetric {
  const _CircularSkillMetric({
    required this.label,
    required this.percent,
    required this.icon,
  });

  final String label;
  final double percent;
  final IconData icon;
}

class _CircularSkillsRow extends StatefulWidget {
  const _CircularSkillsRow();

  @override
  State<_CircularSkillsRow> createState() => _CircularSkillsRowState();
}

class _CircularSkillsRowState extends State<_CircularSkillsRow> {
  bool _triggered = false;

  static const List<_CircularSkillMetric> _metrics = [
    _CircularSkillMetric(
      label: 'Flutter',
      percent: 0.95,
      icon: Icons.flutter_dash_rounded,
    ),
    _CircularSkillMetric(
      label: 'Dart',
      percent: 0.94,
      icon: Icons.code_rounded,
    ),
    _CircularSkillMetric(
      label: 'Riverpod & Provider',
      percent: 0.92,
      icon: Icons.hub_rounded,
    ),
    _CircularSkillMetric(
      label: 'SQFlite & MySQL',
      percent: 0.91,
      icon: Icons.storage_rounded,
    ),
    _CircularSkillMetric(
      label: 'Clean Architecture',
      percent: 0.90,
      icon: Icons.layers_rounded,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;

    return VisibilityDetector(
      key: const ValueKey('about-skill-rings'),
      onVisibilityChanged: (info) {
        if (!_triggered &&
            mounted &&
            (info.visibleFraction > 0.05 || info.visibleBounds.height > 32)) {
          setState(() => _triggered = true);
        }
      },
      child: RepaintBoundary(
        child: Wrap(
          alignment: WrapAlignment.center,
          spacing: isMobile ? AppSpacing.lg : AppSpacing.xxl,
          runSpacing: AppSpacing.xl,
          children: [
            for (final item in _metrics)
              _CircularSkillGauge(
                metric: item,
                animateIn: _triggered,
              ),
          ],
        ),
      ),
    );
  }
}

class _CircularSkillGauge extends StatelessWidget {
  const _CircularSkillGauge({
    required this.metric,
    required this.animateIn,
  });

  final _CircularSkillMetric metric;
  final bool animateIn;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final tokens = context.tokens;
    final ringSize = context.isMobile ? 104.0 : 126.0;
    final targetPercent = animateIn ? metric.percent : 0.0;

    return SizedBox(
      width: context.isMobile ? 132 : 168,
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: targetPercent),
        duration: const Duration(milliseconds: 1100),
        curve: Curves.easeOutCubic,
        builder: (context, value, _) {
          final currentInt = (value * 100).round();
          return Column(
            children: [
              SizedBox(
                width: ringSize,
                height: ringSize,
                child: CustomPaint(
                  painter: _OrangeArcPainter(
                    progress: value,
                    trackColor: tokens.subtleSurface,
                  ),
                  child: Center(
                    child: Icon(
                      metric.icon,
                      size: context.isMobile ? 32 : 40,
                      color: AppColors.darkTextSecondary,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              ShaderMask(
                shaderCallback: (bounds) =>
                    AppColors.brandGradient.createShader(bounds),
                child: Text(
                  '$currentInt%',
                  style: textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                metric.label,
                textAlign: TextAlign.center,
                style: textTheme.titleMedium?.copyWith(
                  color: tokens.softText,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _OrangeArcPainter extends CustomPainter {
  const _OrangeArcPainter({
    required this.progress,
    required this.trackColor,
  });

  final double progress;
  final Color trackColor;

  @override
  void paint(Canvas canvas, Size size) {
    const strokeWidth = 10.0;
    final center = size.center(Offset.zero);
    final radius = (size.shortestSide - strokeWidth) / 2;
    final rect = Rect.fromCircle(center: center, radius: radius);

    final trackPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;
    canvas.drawCircle(center, radius, trackPaint);

    if (progress <= 0.001) return;

    final arcPaint = Paint()
      ..shader = const LinearGradient(
        colors: [AppColors.primary, AppColors.primaryDark],
      ).createShader(rect)
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = strokeWidth;

    canvas.drawArc(
      rect,
      -math.pi / 2,
      2 * math.pi * progress.clamp(0.0, 1.0),
      false,
      arcPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _OrangeArcPainter oldDelegate) =>
      oldDelegate.progress != progress || oldDelegate.trackColor != trackColor;
}
