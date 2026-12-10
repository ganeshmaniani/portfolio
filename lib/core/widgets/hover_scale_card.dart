import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../constants/app_constants.dart';
import '../responsive/breakpoints.dart';
import '../theme/app_colors.dart';
import 'custom_cursor_overlay.dart';

/// Interactive card container with desktop/web hover lift, scale, orange border glow,
/// and custom cursor feedback.
class HoverScaleCard extends StatefulWidget {
  const HoverScaleCard({
    super.key,
    required this.child,
    this.onTap,
    this.padding = const EdgeInsets.all(AppSpacing.lg),
    this.borderRadius = AppRadii.lg,
    this.hoverScale = 1.015,
    this.liftY = -4.0,
    this.semanticLabel,
  });

  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;
  final double borderRadius;
  final double hoverScale;
  final double liftY;
  final String? semanticLabel;

  @override
  State<HoverScaleCard> createState() => _HoverScaleCardState();
}

class _HoverScaleCardState extends State<HoverScaleCard> {
  bool _hovered = false;

  bool _supportsHover(BuildContext context) {
    if (context.isMobile) return false;
    return kIsWeb ||
        Theme.of(context).platform == TargetPlatform.windows ||
        Theme.of(context).platform == TargetPlatform.macOS ||
        Theme.of(context).platform == TargetPlatform.linux;
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final colorScheme = Theme.of(context).colorScheme;
    final canHover = _supportsHover(context);
    final activeHover = canHover && _hovered;

    Widget content = AnimatedContainer(
      duration: AppDurations.fast,
      curve: AppDurations.defaultCurve,
      transform: Matrix4.identity()
        ..translateByDouble(0.0, activeHover ? widget.liftY : 0.0, 0.0, 1.0)
        ..scaleByDouble(
          activeHover ? widget.hoverScale : 1.0,
          activeHover ? widget.hoverScale : 1.0,
          1.0,
          1.0,
        ),
      transformAlignment: Alignment.center,
      decoration: BoxDecoration(
        color: tokens.cardBackground,
        borderRadius: BorderRadius.circular(widget.borderRadius),
        border: Border.all(
          color: activeHover
              ? colorScheme.primary.withValues(alpha: 0.72)
              : tokens.border,
          width: activeHover ? 1.4 : 1.0,
        ),
        boxShadow: [
          BoxShadow(
            color: activeHover
                ? colorScheme.primary.withValues(alpha: 0.16)
                : Colors.black.withValues(alpha: 0.08),
            blurRadius: activeHover ? 26 : 12,
            offset: Offset(0, activeHover ? 10 : 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(widget.borderRadius),
        clipBehavior: Clip.antiAlias,
        child: widget.onTap != null
            ? InkWell(
                onTap: widget.onTap,
                borderRadius: BorderRadius.circular(widget.borderRadius),
                child: Padding(
                  padding: widget.padding,
                  child: widget.child,
                ),
              )
            : Padding(
                padding: widget.padding,
                child: widget.child,
              ),
      ),
    );

    if (canHover) {
      content = MouseRegion(
        cursor: widget.onTap != null
            ? SystemMouseCursors.click
            : SystemMouseCursors.basic,
        onEnter: (_) {
          setState(() => _hovered = true);
          if (widget.onTap != null) {
            CustomCursorOverlay.setHovering(context, true);
          }
        },
        onExit: (_) {
          setState(() => _hovered = false);
          if (widget.onTap != null) {
            CustomCursorOverlay.setHovering(context, false);
          }
        },
        child: content,
      );
    }

    if (widget.semanticLabel != null) {
      content = Semantics(
        button: widget.onTap != null,
        label: widget.semanticLabel,
        child: content,
      );
    }

    return content;
  }
}
