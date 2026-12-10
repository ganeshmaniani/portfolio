import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../constants/app_constants.dart';
import '../theme/app_colors.dart';
import 'custom_cursor_overlay.dart';

enum CustomButtonVariant { primary, secondary, outlined }

/// Accessible button enforcing a minimum 48px touch target, hover glow,
/// tactile press-scale feedback, and custom-cursor hover expansion.
class CustomButton extends StatefulWidget {
  const CustomButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.faIcon,
    this.variant = CustomButtonVariant.primary,
    this.isLoading = false,
    this.tooltip,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final FaIconData? faIcon;
  final CustomButtonVariant variant;
  final bool isLoading;
  final String? tooltip;

  @override
  State<CustomButton> createState() => _CustomButtonState();
}

class _CustomButtonState extends State<CustomButton> {
  bool _hovered = false;
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final tokens = context.tokens;

    final Widget inner = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.isLoading) ...[
          SizedBox(
            width: 18,
            height: 18,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: widget.variant == CustomButtonVariant.primary
                  ? Colors.white
                  : colorScheme.primary,
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
        ] else if (widget.faIcon != null) ...[
          FaIcon(widget.faIcon, size: 17),
          const SizedBox(width: AppSpacing.sm),
        ] else if (widget.icon != null) ...[
          Icon(widget.icon, size: 18),
          const SizedBox(width: AppSpacing.sm),
        ],
        Flexible(
          child: Text(
            widget.label,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
        ),
      ],
    );

    final ButtonStyle baseStyle = ButtonStyle(
      minimumSize: const WidgetStatePropertyAll(
        Size(AppConstants.minTouchTarget, AppConstants.minTouchTarget),
      ),
      padding: const WidgetStatePropertyAll(
        EdgeInsets.symmetric(horizontal: AppSpacing.xl, vertical: 14),
      ),
      shape: WidgetStatePropertyAll(
        RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadii.sm),
        ),
      ),
    );

    Widget button;
    switch (widget.variant) {
      case CustomButtonVariant.primary:
        button = AnimatedContainer(
          duration: AppDurations.fast,
          decoration: BoxDecoration(
            gradient: AppColors.brandGradient,
            borderRadius: BorderRadius.circular(AppRadii.sm),
            boxShadow: _hovered
                ? [
                    BoxShadow(
                      color: AppColors.primary.withValues(alpha: 0.38),
                      blurRadius: 18,
                      offset: const Offset(0, 6),
                    ),
                  ]
                : null,
          ),
          child: ElevatedButton(
            onPressed: widget.isLoading ? null : widget.onPressed,
            style: baseStyle.copyWith(
              backgroundColor: const WidgetStatePropertyAll(Colors.transparent),
              shadowColor: const WidgetStatePropertyAll(Colors.transparent),
              foregroundColor: const WidgetStatePropertyAll(Colors.white),
            ),
            child: inner,
          ),
        );
      case CustomButtonVariant.secondary:
        button = ElevatedButton(
          onPressed: widget.isLoading ? null : widget.onPressed,
          style: baseStyle.copyWith(
            backgroundColor: WidgetStatePropertyAll(tokens.subtleSurface),
            foregroundColor: WidgetStatePropertyAll(colorScheme.onSurface),
            elevation: const WidgetStatePropertyAll(0),
            side: WidgetStatePropertyAll(
              BorderSide(
                color: _hovered ? AppColors.primary : tokens.border,
              ),
            ),
          ),
          child: inner,
        );
      case CustomButtonVariant.outlined:
        button = OutlinedButton(
          onPressed: widget.isLoading ? null : widget.onPressed,
          style: baseStyle.copyWith(
            foregroundColor: WidgetStatePropertyAll(
              _hovered
                  ? AppColors.primary
                  : (Theme.of(context).brightness == Brightness.dark
                      ? AppColors.darkTextSecondary
                      : colorScheme.onSurface),
            ),
            side: WidgetStatePropertyAll(
              BorderSide(
                color: _hovered
                    ? AppColors.primary
                    : (Theme.of(context).brightness == Brightness.dark
                        ? AppColors.darkTextSecondary
                        : tokens.border),
                width: 1.6,
              ),
            ),
          ),
          child: inner,
        );
    }

    button = MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) {
        setState(() => _hovered = true);
        CustomCursorOverlay.setHovering(context, true);
      },
      onExit: (_) {
        setState(() {
          _hovered = false;
          _pressed = false;
        });
        CustomCursorOverlay.setHovering(context, false);
      },
      child: Listener(
        onPointerDown: (_) => setState(() => _pressed = true),
        onPointerUp: (_) => setState(() => _pressed = false),
        onPointerCancel: (_) => setState(() => _pressed = false),
        child: AnimatedScale(
          scale: _pressed ? 0.965 : (_hovered ? 1.02 : 1.0),
          duration: const Duration(milliseconds: 120),
          curve: AppDurations.defaultCurve,
          child: button,
        ),
      ),
    );

    if (widget.tooltip != null) {
      button = Tooltip(message: widget.tooltip!, child: button);
    }
    return button;
  }
}
