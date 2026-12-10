import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/constants/app_constants.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/theme_provider.dart';
import '../../data/portfolio_data.dart';
import 'navigation_provider.dart';

/// Responsive slide-out drawer matching the Figma dark/orange mobile navigation.
class MobileNavDrawer extends ConsumerWidget {
  const MobileNavDrawer({
    super.key,
    required this.onSelectSection,
  });

  final ValueChanged<PortfolioSection> onSelectSection;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activeSection = ref.watch(activeSectionProvider);
    final isDark = ref.watch(themeModeProvider) == ThemeMode.dark;
    final colorScheme = Theme.of(context).colorScheme;
    final tokens = context.tokens;

    return Drawer(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      child: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ShaderMask(
                          shaderCallback: (bounds) =>
                              AppColors.logoGradient.createShader(bounds),
                          child: Text(
                            'GANESH',
                            style: GoogleFonts.k2d(
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        Text(
                          PortfolioData.owner.title,
                          style:
                              Theme.of(context).textTheme.bodySmall?.copyWith(
                                    color: tokens.mutedText,
                                  ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: 'Close menu',
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close_rounded),
                  ),
                ],
              ),
            ),
            Divider(color: tokens.border, height: 1),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.all(AppSpacing.md),
                itemCount: PortfolioSection.values.length,
                separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.xs),
                itemBuilder: (context, index) {
                  final section = PortfolioSection.values[index];
                  final selected = activeSection == section;

                  return ListTile(
                    minTileHeight: AppConstants.minTouchTarget,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppRadii.sm),
                    ),
                    selected: selected,
                    selectedTileColor:
                        colorScheme.primary.withValues(alpha: 0.14),
                    leading: Icon(
                      section.icon,
                      color: selected ? colorScheme.primary : tokens.mutedText,
                    ),
                    title: Text(
                      section.label,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: selected
                                ? colorScheme.primary
                                : colorScheme.onSurface,
                            fontWeight:
                                selected ? FontWeight.w700 : FontWeight.w500,
                          ),
                    ),
                    onTap: () {
                      Navigator.of(context).pop();
                      onSelectSection(section);
                    },
                  );
                },
              ),
            ),
            Divider(color: tokens.border, height: 1),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: ListTile(
                minTileHeight: AppConstants.minTouchTarget,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppRadii.sm),
                ),
                tileColor: tokens.cardBackground,
                leading: Icon(
                  isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
                  color: colorScheme.primary,
                ),
                title: Text(isDark ? 'Light Mode' : 'Dark Mode'),
                trailing: Switch.adaptive(
                  value: isDark,
                  onChanged: (_) =>
                      ref.read(themeModeProvider.notifier).toggle(),
                ),
                onTap: () => ref.read(themeModeProvider.notifier).toggle(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
