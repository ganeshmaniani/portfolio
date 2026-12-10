import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';

import '../../core/responsive/responsive_typography.dart';
import '../../core/theme/app_colors.dart';

/// Animated typing display title with fixed 2-line vertical slot so content
/// underneath never jumps up and down as phrases cycle.
class HeroTypewriterText extends StatelessWidget {
  const HeroTypewriterText({
    super.key,
    required this.roles,
    this.textAlign = TextAlign.start,
  });

  final List<String> roles;
  final TextAlign textAlign;

  @override
  Widget build(BuildContext context) {
    final fontSize = ResponsiveTypography.fluid(context, min: 30, max: 50);
    const lineHeight = 1.15;
    final slotHeight = fontSize * lineHeight * 2 + 6;

    final style = Theme.of(context).textTheme.displayLarge?.copyWith(
          fontSize: fontSize,
          fontWeight: FontWeight.w900,
          color: Colors.white,
          height: lineHeight,
        );

    return Semantics(
      label: roles.join(', '),
      child: SizedBox(
        height: slotHeight,
        child: Align(
          alignment: textAlign == TextAlign.center
              ? Alignment.topCenter
              : Alignment.topLeft,
          child: ShaderMask(
            shaderCallback: (bounds) =>
                AppColors.heroTitleGradient.createShader(bounds),
            child: DefaultTextStyle(
              style: style ??
                  TextStyle(
                    fontSize: fontSize,
                    color: Colors.white,
                    height: lineHeight,
                  ),
              textAlign: textAlign,
              child: AnimatedTextKit(
                repeatForever: true,
                pause: const Duration(milliseconds: 1400),
                animatedTexts: [
                  for (final role in roles)
                    TypewriterAnimatedText(
                      role,
                      speed: const Duration(milliseconds: 65),
                      cursor: '|',
                      textAlign: textAlign,
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
