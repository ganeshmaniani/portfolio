import 'package:flutter/material.dart';

import '../constants/app_constants.dart';
import '../responsive/breakpoints.dart';
import '../responsive/responsive_typography.dart';
import '../theme/app_colors.dart';

/// Consistent header for every portfolio section with eyebrow, title, and subtitle.
class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.eyebrow,
    required this.title,
    required this.subtitle,
    this.centerAlign = true,
  });

  final String eyebrow;
  final String title;
  final String subtitle;
  final bool centerAlign;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final align = centerAlign ? CrossAxisAlignment.center : CrossAxisAlignment.start;
    final textAlign = centerAlign ? TextAlign.center : TextAlign.start;

    return Column(
      crossAxisAlignment: align,
      children: [
        Text(
          title,
          textAlign: textAlign,
          style: textTheme.headlineLarge?.copyWith(
            fontSize: ResponsiveTypography.sectionTitle(context),
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: AppSpacing.sm + 4),
        ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: context.isMobile ? 480 : 720,
          ),
          child: Text(
            subtitle,
            textAlign: textAlign,
            style: textTheme.bodyLarge?.copyWith(
              color: context.tokens.mutedText,
              fontSize: ResponsiveTypography.sectionSubtitle(context),
            ),
          ),
        ),
      ],
    );
  }
}
