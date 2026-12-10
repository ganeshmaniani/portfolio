import 'package:flutter/material.dart';

import '../constants/app_constants.dart';
import '../responsive/breakpoints.dart';

/// Wraps each portfolio section with centered max-width constraints,
/// adaptive padding, and a [RepaintBoundary] for smooth GPU-composited scrolling.
class SectionWrapper extends StatelessWidget {
  const SectionWrapper({
    super.key,
    required this.sectionId,
    required this.child,
    this.sectionKey,
    this.onVisibilityChanged,
    this.alternateBackground = false,
    this.verticalPadding,
  });

  final String sectionId;
  final Widget child;
  final GlobalKey? sectionKey;
  final ValueChanged<double>? onVisibilityChanged;
  final bool alternateBackground;
  final double? verticalPadding;

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;
    final horizontalPad = isMobile ? AppSpacing.md : AppSpacing.xl;
    final verticalPad = verticalPadding ??
        (isMobile
            ? AppSpacing.sectionVerticalMobile
            : AppSpacing.sectionVerticalDesktop);
    final surfaceColor = alternateBackground
        ? Theme.of(context).colorScheme.surface.withValues(alpha: 0.45)
        : Colors.transparent;

    return RepaintBoundary(
      child: Container(
        key: sectionKey,
        width: double.infinity,
        color: surfaceColor,
        padding: EdgeInsets.symmetric(
          horizontal: horizontalPad,
          vertical: verticalPad,
        ),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppConstants.maxContentWidth,
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}
