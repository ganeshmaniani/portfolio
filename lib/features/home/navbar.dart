import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/constants/app_constants.dart';
import '../../core/responsive/breakpoints.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/theme_provider.dart';
import '../../core/widgets/custom_button.dart';
import '../../core/widgets/custom_cursor_overlay.dart';
import '../../data/portfolio_data.dart';
import 'navigation_provider.dart';

/// Sticky Figma-aligned navigation bar with gradient wordmark, centered links,
/// orange Hire Me CTA, theme switcher, and mobile drawer trigger.
class PortfolioNavbar extends ConsumerWidget {
  const PortfolioNavbar({
    super.key,
    required this.onSelectSection,
    required this.onOpenDrawer,
    required this.isElevated,
  });

  final ValueChanged<PortfolioSection> onSelectSection;
  final VoidCallback onOpenDrawer;
  final bool isElevated;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activeSection = ref.watch(activeSectionProvider);
    final scrollProgress = ref.watch(scrollProgressProvider);
    final themeMode = ref.watch(themeModeProvider);
    final tokens = context.tokens;
    final isDesktop = context.isDesktop;
    final isMobile = context.isMobile;
    final navHeight = isDesktop
        ? AppConstants.navbarHeightDesktop
        : AppConstants.navbarHeightMobile;

    return AnimatedContainer(
      duration: AppDurations.fast,
      height: navHeight,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Theme.of(context).brightness == Brightness.dark
            ? const Color(0xF5121212)
            : const Color(0xF5FFFFFF),
        border: Border(
          bottom: BorderSide(
            color: isElevated ? tokens.border : Colors.transparent,
          ),
        ),
      ),
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? AppSpacing.md : AppSpacing.xl,
      ),
      child: Column(
        children: [
          Expanded(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  maxWidth: AppConstants.maxContentWidth,
                ),
                child: Row(
                  children: [
                    if (!isDesktop) ...[
                      Semantics(
                        button: true,
                        label: 'Open navigation menu',
                        child: SizedBox(
                          width: AppConstants.minTouchTarget,
                          height: AppConstants.minTouchTarget,
                          child: IconButton(
                            tooltip: 'Menu',
                            onPressed: onOpenDrawer,
                            icon: const Icon(Icons.menu_rounded),
                          ),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.xs),
                    ],
                    _BrandLogo(
                      onTap: () => onSelectSection(PortfolioSection.home),
                    ),
                    if (isDesktop) ...[
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: Center(
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                for (final section in PortfolioSection.values)
                                  _NavLinkItem(
                                    label: section.label,
                                    isActive: activeSection == section,
                                    onTap: () => onSelectSection(section),
                                  ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.md),
                    ] else
                      const Spacer(),
                    _ThemeToggleButton(
                      isDark: themeMode == ThemeMode.dark,
                      onToggle: () =>
                          ref.read(themeModeProvider.notifier).toggle(),
                    ),
                    if (!isMobile) ...[
                      const SizedBox(width: AppSpacing.sm),
                      CustomButton(
                        label: 'Hire Me',
                        onPressed: () =>
                            onSelectSection(PortfolioSection.contact),
                        tooltip: 'Jump to contact form',
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
          // Subtle top reading progress indicator
          Align(
            alignment: Alignment.centerLeft,
            child: FractionallySizedBox(
              widthFactor: scrollProgress,
              child: Container(
                height: 2.5,
                decoration: const BoxDecoration(
                  gradient: AppColors.logoGradient,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BrandLogo extends StatelessWidget {
  const _BrandLogo({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: 'Scroll to top - ${PortfolioData.owner.name}',
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadii.sm),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.xs,
            vertical: AppSpacing.xs,
          ),
          child: ShaderMask(
            shaderCallback: (bounds) =>
                AppColors.logoGradient.createShader(bounds),
            child: Text(
              'GANESH',
              style: GoogleFonts.k2d(
                fontSize: context.isMobile ? 22 : 26,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.2,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavLinkItem extends StatefulWidget {
  const _NavLinkItem({
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  final String label;
  final bool isActive;
  final VoidCallback onTap;

  @override
  State<_NavLinkItem> createState() => _NavLinkItemState();
}

class _NavLinkItemState extends State<_NavLinkItem> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final highlighted = widget.isActive || _hovered;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) {
        setState(() => _hovered = true);
        CustomCursorOverlay.setHovering(context, true);
      },
      onExit: (_) {
        setState(() => _hovered = false);
        CustomCursorOverlay.setHovering(context, false);
      },
      child: InkWell(
        onTap: widget.onTap,
        borderRadius: BorderRadius.circular(AppRadii.sm),
        child: Container(
          constraints: const BoxConstraints(
            minHeight: AppConstants.minTouchTarget,
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md - 2,
            vertical: AppSpacing.sm,
          ),
          alignment: Alignment.center,
          child: Text(
            widget.label,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontSize: 16,
                  color: highlighted
                      ? colorScheme.primary
                      : AppColors.darkTextSecondary,
                  fontWeight:
                      widget.isActive ? FontWeight.w700 : FontWeight.w500,
                ),
          ),
        ),
      ),
    );
  }
}

class _ThemeToggleButton extends StatelessWidget {
  const _ThemeToggleButton({
    required this.isDark,
    required this.onToggle,
  });

  final bool isDark;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final colorScheme = Theme.of(context).colorScheme;

    return Semantics(
      button: true,
      label: isDark ? 'Switch to light theme' : 'Switch to dark theme',
      child: Tooltip(
        message: isDark ? 'Switch to Light Mode' : 'Switch to Dark Mode',
        child: Container(
          width: AppConstants.minTouchTarget,
          height: AppConstants.minTouchTarget,
          decoration: BoxDecoration(
            color: tokens.cardBackground,
            borderRadius: BorderRadius.circular(AppRadii.sm),
            border: Border.all(color: tokens.border),
          ),
          child: IconButton(
            onPressed: onToggle,
            icon: AnimatedSwitcher(
              duration: AppDurations.fast,
              child: Icon(
                isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
                key: ValueKey(isDark),
                size: 20,
                color: colorScheme.primary,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
