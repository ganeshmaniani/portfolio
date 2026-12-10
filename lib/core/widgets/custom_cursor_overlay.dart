import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

import '../theme/app_colors.dart';

@immutable
class _CursorState {
  const _CursorState({
    this.dotPos,
    this.ringPos,
    this.visible = false,
    this.pressed = false,
    this.hoveringInteractive = false,
  });

  final Offset? dotPos;
  final Offset? ringPos;
  final bool visible;
  final bool pressed;
  final bool hoveringInteractive;

  _CursorState copyWith({
    Offset? dotPos,
    Offset? ringPos,
    bool? visible,
    bool? pressed,
    bool? hoveringInteractive,
  }) {
    return _CursorState(
      dotPos: dotPos ?? this.dotPos,
      ringPos: ringPos ?? this.ringPos,
      visible: visible ?? this.visible,
      pressed: pressed ?? this.pressed,
      hoveringInteractive: hoveringInteractive ?? this.hoveringInteractive,
    );
  }
}

class _CursorScope extends InheritedWidget {
  const _CursorScope({
    required this.onHoverChanged,
    required super.child,
  });

  final ValueChanged<bool> onHoverChanged;

  @override
  bool updateShouldNotify(covariant _CursorScope oldWidget) => false;
}

/// Custom desktop/web mouse cursor overlay featuring a crisp center dot,
/// a smoothly trailing accent ring, interactive hover expansion, and click pulse.
///
/// Uses a scoped [ValueNotifier] + [RepaintBoundary] so pointer movement never
/// rebuilds the underlying page or interferes with scrolling.
class CustomCursorOverlay extends StatefulWidget {
  const CustomCursorOverlay({
    super.key,
    required this.child,
  });

  final Widget child;

  /// Notifies the nearest [CustomCursorOverlay] when hovering an interactive target.
  static void setHovering(BuildContext context, bool hovering) {
    final scope = context.getInheritedWidgetOfExactType<_CursorScope>();
    scope?.onHoverChanged(hovering);
  }

  @override
  State<CustomCursorOverlay> createState() => _CustomCursorOverlayState();
}

class _CustomCursorOverlayState extends State<CustomCursorOverlay>
    with SingleTickerProviderStateMixin {
  late final Ticker _ticker;
  final ValueNotifier<_CursorState> _cursorNotifier =
      ValueNotifier(const _CursorState());

  bool get _isDesktopLike {
    if (kIsWeb) return true;
    return switch (defaultTargetPlatform) {
      TargetPlatform.windows ||
      TargetPlatform.macOS ||
      TargetPlatform.linux =>
        true,
      _ => false,
    };
  }

  bool _isPointerSupported(PointerDeviceKind kind) =>
      kind != PointerDeviceKind.touch;

  @override
  void initState() {
    super.initState();
    _ticker = createTicker(_onTick);
  }

  @override
  void dispose() {
    _ticker.dispose();
    _cursorNotifier.dispose();
    super.dispose();
  }

  void _onTick(Duration elapsed) {
    final current = _cursorNotifier.value;
    final target = current.dotPos;
    final ring = current.ringPos;
    if (target == null || ring == null || !current.visible) {
      _ticker.stop();
      return;
    }

    final next = Offset.lerp(ring, target, 0.24)!;
    if ((next - target).distance < 0.4) {
      _cursorNotifier.value = current.copyWith(ringPos: target);
      _ticker.stop();
    } else {
      _cursorNotifier.value = current.copyWith(ringPos: next);
    }
  }

  void _updateMousePosition(Offset position, {bool? pressed}) {
    final current = _cursorNotifier.value;
    _cursorNotifier.value = current.copyWith(
      dotPos: position,
      ringPos: current.ringPos ?? position,
      visible: true,
      pressed: pressed ?? current.pressed,
    );
    if (!_ticker.isActive) {
      _ticker.start();
    }
  }

  void _setHovering(bool hovering) {
    if (!_isDesktopLike) return;
    final current = _cursorNotifier.value;
    if (current.hoveringInteractive != hovering) {
      _cursorNotifier.value = current.copyWith(hoveringInteractive: hovering);
    }
  }

  void _handlePointerEvent(PointerEvent event) {
    if (!_isDesktopLike) return;
    if (!_isPointerSupported(event.kind)) {
      if (_cursorNotifier.value.visible) {
        _cursorNotifier.value = _cursorNotifier.value.copyWith(
          visible: false,
          pressed: false,
          hoveringInteractive: false,
        );
        _ticker.stop();
      }
      return;
    }
    _updateMousePosition(event.position);
  }

  @override
  Widget build(BuildContext context) {
    if (!_isDesktopLike) return widget.child;

    return _CursorScope(
      onHoverChanged: _setHovering,
      child: Listener(
        behavior: HitTestBehavior.translucent,
        onPointerHover: _handlePointerEvent,
        onPointerMove: _handlePointerEvent,
        onPointerDown: (event) {
          if (_isPointerSupported(event.kind)) {
            _updateMousePosition(event.position, pressed: true);
          }
        },
        onPointerUp: (_) {
          if (_cursorNotifier.value.pressed) {
            _cursorNotifier.value =
                _cursorNotifier.value.copyWith(pressed: false);
          }
        },
        onPointerCancel: (_) {
          if (_cursorNotifier.value.pressed) {
            _cursorNotifier.value =
                _cursorNotifier.value.copyWith(pressed: false);
          }
        },
        child: MouseRegion(
          opaque: false,
          onExit: (_) {
            if (_cursorNotifier.value.visible) {
              _cursorNotifier.value = _cursorNotifier.value.copyWith(
                visible: false,
                pressed: false,
                hoveringInteractive: false,
              );
              _ticker.stop();
            }
          },
          child: Stack(
            children: [
              widget.child,
              Positioned.fill(
                child: IgnorePointer(
                  child: RepaintBoundary(
                    child: ValueListenableBuilder<_CursorState>(
                      valueListenable: _cursorNotifier,
                      builder: (context, state, _) {
                        if (!state.visible ||
                            state.dotPos == null ||
                            state.ringPos == null) {
                          return const SizedBox.shrink();
                        }

                        final colorScheme = Theme.of(context).colorScheme;
                        final isDark =
                            Theme.of(context).brightness == Brightness.dark;
                        final dotPos = state.dotPos!;
                        final ringPos = state.ringPos!;
                        final ringSize = state.pressed
                            ? 52.0
                            : (state.hoveringInteractive ? 46.0 : 34.0);
                        final dotSize = state.pressed
                            ? 6.0
                            : (state.hoveringInteractive ? 6.5 : 9.0);
                        final accent = state.pressed
                            ? AppColors.logoEnd
                            : colorScheme.primary;

                        return Stack(
                          children: [
                            Positioned(
                              left: ringPos.dx - ringSize / 2,
                              top: ringPos.dy - ringSize / 2,
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 120),
                                curve: Curves.easeOutCubic,
                                width: ringSize,
                                height: ringSize,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: accent.withValues(
                                    alpha: state.pressed
                                        ? 0.18
                                        : (state.hoveringInteractive
                                            ? 0.12
                                            : 0.05),
                                  ),
                                  border: Border.all(
                                    color: accent.withValues(
                                      alpha: isDark ? 0.88 : 0.78,
                                    ),
                                    width: state.hoveringInteractive ||
                                            state.pressed
                                        ? 2.0
                                        : 1.5,
                                  ),
                                ),
                              ),
                            ),
                            Positioned(
                              left: dotPos.dx - dotSize / 2,
                              top: dotPos.dy - dotSize / 2,
                              child: Container(
                                width: dotSize,
                                height: dotSize,
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: AppColors.brandGradient,
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
