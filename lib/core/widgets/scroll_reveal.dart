import 'package:flutter/material.dart';
import 'package:visibility_detector/visibility_detector.dart';

import '../constants/app_constants.dart';

/// Reveals its [child] with a subtle fade once any part of it enters the viewport.
///
/// Uses pixel-height visibility thresholds so tall sections (such as the
/// 17-card portfolio grid on mobile) never stay hidden at opacity 0.
class ScrollReveal extends StatefulWidget {
  const ScrollReveal({
    super.key,
    required this.revealKey,
    required this.child,
    this.delay = Duration.zero,
  });

  final Key revealKey;
  final Widget child;
  final Duration delay;

  @override
  State<ScrollReveal> createState() => _ScrollRevealState();
}

class _ScrollRevealState extends State<ScrollReveal> {
  bool _visible = false;

  void _handleVisibility(VisibilityInfo info) {
    if (_visible || !mounted) return;
    if (info.visibleFraction > 0.01 || info.visibleBounds.height > 16) {
      if (widget.delay == Duration.zero) {
        setState(() => _visible = true);
      } else {
        Future<void>.delayed(widget.delay, () {
          if (mounted && !_visible) {
            setState(() => _visible = true);
          }
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: widget.revealKey,
      onVisibilityChanged: _handleVisibility,
      child: RepaintBoundary(
        child: AnimatedOpacity(
          opacity: _visible ? 1.0 : 0.0,
          duration: AppDurations.medium,
          curve: AppDurations.defaultCurve,
          child: widget.child,
        ),
      ),
    );
  }
}
