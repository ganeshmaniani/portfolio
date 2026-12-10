import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../constants/app_constants.dart';
import '../theme/app_colors.dart';
import 'custom_cursor_overlay.dart';

/// Accessible circular icon button matching Figma's 40px dark outline circles
/// inside a 48x48 minimum touch target.
class SocialIconButton extends StatefulWidget {
  const SocialIconButton({
    super.key,
    this.icon,
    this.faIcon,
    required this.tooltip,
    required this.onPressed,
  }) : assert(icon != null || faIcon != null, 'Provide either icon or faIcon.');

  final IconData? icon;
  final FaIconData? faIcon;
  final String tooltip;
  final VoidCallback onPressed;

  @override
  State<SocialIconButton> createState() => _SocialIconButtonState();
}

class _SocialIconButtonState extends State<SocialIconButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final colorScheme = Theme.of(context).colorScheme;
    final iconColor = _hovered
        ? colorScheme.primary
        : (Theme.of(context).brightness == Brightness.dark
            ? AppColors.darkTextSoft
            : colorScheme.onSurface);

    return Semantics(
      button: true,
      label: widget.tooltip,
      child: Tooltip(
        message: widget.tooltip,
        child: MouseRegion(
          cursor: SystemMouseCursors.click,
          onEnter: (_) {
            setState(() => _hovered = true);
            CustomCursorOverlay.setHovering(context, true);
          },
          onExit: (_) {
            setState(() => _hovered = false);
            CustomCursorOverlay.setHovering(context, false);
          },
          child: SizedBox(
            width: AppConstants.minTouchTarget,
            height: AppConstants.minTouchTarget,
            child: Center(
              child: AnimatedContainer(
                duration: AppDurations.fast,
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _hovered
                      ? colorScheme.primary.withValues(alpha: 0.16)
                      : tokens.cardBackground,
                  border: Border.all(
                    color: _hovered
                        ? colorScheme.primary
                        : (Theme.of(context).brightness == Brightness.dark
                            ? const Color(0xFF575757)
                            : tokens.border),
                  ),
                ),
                child: IconButton(
                  onPressed: widget.onPressed,
                  padding: EdgeInsets.zero,
                  icon: widget.faIcon != null
                      ? FaIcon(widget.faIcon, size: 17, color: iconColor)
                      : Icon(widget.icon, size: 18, color: iconColor),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
