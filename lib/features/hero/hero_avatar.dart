import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';
import '../../core/responsive/breakpoints.dart';
import '../../core/theme/app_colors.dart';

/// Figma-style Hero portrait: transparent cutout with gentle vertical float
/// and breathing orange ambient glow above a soft circular dark backdrop.
class HeroAvatar extends StatefulWidget {
  const HeroAvatar({super.key});

  @override
  State<HeroAvatar> createState() => _HeroAvatarState();
}

class _HeroAvatarState extends State<HeroAvatar>
    with SingleTickerProviderStateMixin {
  late final AnimationController _floatController;

  @override
  void initState() {
    super.initState();
    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _floatController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = context.isMobile
        ? 270.0
        : context.isTablet
            ? 340.0
            : 430.0;
    final circleSize = size * 0.92;
    final tokens = context.tokens;
    final colorScheme = Theme.of(context).colorScheme;

    return RepaintBoundary(
      child: SizedBox(
        width: size,
        height: size * 1.15,
        child: Stack(
          alignment: Alignment.bottomCenter,
          children: [
            // Breathing circular backdrop behind the portrait cutout
            AnimatedBuilder(
              animation: _floatController,
              builder: (context, _) {
                final t = Curves.easeInOut.transform(_floatController.value);
                return Container(
                  width: circleSize,
                  height: circleSize,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: tokens.portraitBackdrop,
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withValues(
                          alpha: 0.10 + t * 0.10,
                        ),
                        blurRadius: 52 + t * 24,
                        spreadRadius: 2 + t * 4,
                      ),
                    ],
                  ),
                );
              },
            ),
            // Floating portrait cutout overlapping upward above the circle
            Positioned.fill(
              child: ClipPath(
                clipper: _BottomCircleClipper(circleSize: circleSize),
                child: AnimatedBuilder(
                  animation: _floatController,
                  builder: (context, child) {
                    final dy = (0.5 - Curves.easeInOut.transform(_floatController.value)) * 12;
                    return Transform.translate(
                      offset: Offset(0, dy),
                      child: child,
                    );
                  },
                  child: Image(
                    image: ResizeImage(
                      const AssetImage(AppConstants.profileImageAsset),
                      width: 380,
                    ),
                    fit: BoxFit.contain,
                    alignment: Alignment.bottomCenter,
                    semanticLabel: 'Sudalai Ganesh M profile cutout',
                    errorBuilder: (_, _, _) => Center(
                      child: Text(
                        AppConstants.ownerInitials,
                        style:
                            Theme.of(context).textTheme.displayLarge?.copyWith(
                                  color: colorScheme.primary,
                                ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BottomCircleClipper extends CustomClipper<Path> {
  const _BottomCircleClipper({required this.circleSize});

  final double circleSize;

  @override
  Path getClip(Size size) {
    return Path()
      ..addRect(Rect.fromLTWH(0, 0, size.width, size.height - circleSize / 2))
      ..addOval(
        Rect.fromCircle(
          center: Offset(size.width / 2, size.height - circleSize / 2),
          radius: circleSize / 2,
        ),
      );
  }

  @override
  bool shouldReclip(covariant _BottomCircleClipper oldClipper) =>
      oldClipper.circleSize != circleSize;
}
