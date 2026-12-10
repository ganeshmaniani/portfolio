import 'package:flutter/material.dart';

/// Figma-aligned dark charcoal & vibrant orange color palette
/// with a harmonious light-mode counterpart.
abstract final class AppColors {
  // Brand accents extracted from Figma (587:638)
  static const Color primary = Color(0xFFFD6F00);
  static const Color primaryDark = Color(0xFFE46400);
  static const Color primaryDeep = Color(0xFF984300);
  static const Color primaryMid = Color(0xFFCA5900);
  static const Color logoStart = Color(0xFFFA6E00);
  static const Color logoEnd = Color(0xFFE60026);

  // Secondary compatibility alias used by subtle badges/indicators
  static const Color secondary = Color(0xFFE46400);
  static const Color indigo = Color(0xFFFD6F00);
  static const Color primaryLight = Color(0xFFFD6F00);

  // Dark palette (Matte Charcoal #121212)
  static const Color darkBackground = Color(0xFF121212);
  static const Color darkSurface = Color(0xFF191919);
  static const Color darkCard = Color(0xFF1C1C1C);
  static const Color darkElevated = Color(0xFF242424);
  static const Color darkBorder = Color(0xFF2E2E2E);
  static const Color darkTextPrimary = Color(0xFFFEFEFE);
  static const Color darkTextSecondary = Color(0xFF959595);
  static const Color darkTextMuted = Color(0xFF707070);
  static const Color darkTextSoft = Color(0xFFDFDFDF);

  // Light palette (Clean Neutral + Orange)
  static const Color lightBackground = Color(0xFFF8F8F9);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightCard = Color(0xFFFFFFFF);
  static const Color lightBorder = Color(0xFFE4E4E7);
  static const Color lightTextPrimary = Color(0xFF141414);
  static const Color lightTextSecondary = Color(0xFF52525B);

  // Status colors
  static const Color success = Color(0xFF10B981);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFEF4444);

  static const LinearGradient brandGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, primaryDark],
  );

  static const LinearGradient logoGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [logoStart, logoEnd],
  );

  static const LinearGradient heroTitleGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [primaryDeep, primary, primaryMid],
  );

  static const LinearGradient heroAccentGradient = brandGradient;
}

/// Custom semantic theme tokens exposed via [ThemeData.extension].
@immutable
class PortfolioThemeTokens extends ThemeExtension<PortfolioThemeTokens> {
  const PortfolioThemeTokens({
    required this.cardBackground,
    required this.subtleSurface,
    required this.border,
    required this.mutedText,
    required this.softText,
    required this.glassSurface,
    required this.navBackground,
    required this.heroGlow,
    required this.portraitBackdrop,
  });

  final Color cardBackground;
  final Color subtleSurface;
  final Color border;
  final Color mutedText;
  final Color softText;
  final Color glassSurface;
  final Color navBackground;
  final Color heroGlow;
  final Color portraitBackdrop;

  static const PortfolioThemeTokens dark = PortfolioThemeTokens(
    cardBackground: Color(0x0AFFFFFF), // #FFFFFF0A from Figma
    subtleSurface: Color(0x14FFFFFF), // #FFFFFF14 from Figma
    border: AppColors.darkBorder,
    mutedText: AppColors.darkTextMuted,
    softText: AppColors.darkTextSoft,
    glassSurface: Color(0xCC191919),
    navBackground: Color(0xEB121212),
    heroGlow: Color(0x24FD6F00),
    portraitBackdrop: Color(0x0AFFFFFF),
  );

  static const PortfolioThemeTokens light = PortfolioThemeTokens(
    cardBackground: AppColors.lightCard,
    subtleSurface: Color(0xFFF1F1F3),
    border: AppColors.lightBorder,
    mutedText: AppColors.lightTextSecondary,
    softText: AppColors.lightTextPrimary,
    glassSurface: Color(0xE6FFFFFF),
    navBackground: Color(0xEBFFFFFF),
    heroGlow: Color(0x1CFD6F00),
    portraitBackdrop: Color(0xFFEBEBEE),
  );

  @override
  PortfolioThemeTokens copyWith({
    Color? cardBackground,
    Color? subtleSurface,
    Color? border,
    Color? mutedText,
    Color? softText,
    Color? glassSurface,
    Color? navBackground,
    Color? heroGlow,
    Color? portraitBackdrop,
  }) {
    return PortfolioThemeTokens(
      cardBackground: cardBackground ?? this.cardBackground,
      subtleSurface: subtleSurface ?? this.subtleSurface,
      border: border ?? this.border,
      mutedText: mutedText ?? this.mutedText,
      softText: softText ?? this.softText,
      glassSurface: glassSurface ?? this.glassSurface,
      navBackground: navBackground ?? this.navBackground,
      heroGlow: heroGlow ?? this.heroGlow,
      portraitBackdrop: portraitBackdrop ?? this.portraitBackdrop,
    );
  }

  @override
  PortfolioThemeTokens lerp(
    covariant ThemeExtension<PortfolioThemeTokens>? other,
    double t,
  ) {
    if (other is! PortfolioThemeTokens) return this;
    return PortfolioThemeTokens(
      cardBackground: Color.lerp(cardBackground, other.cardBackground, t)!,
      subtleSurface: Color.lerp(subtleSurface, other.subtleSurface, t)!,
      border: Color.lerp(border, other.border, t)!,
      mutedText: Color.lerp(mutedText, other.mutedText, t)!,
      softText: Color.lerp(softText, other.softText, t)!,
      glassSurface: Color.lerp(glassSurface, other.glassSurface, t)!,
      navBackground: Color.lerp(navBackground, other.navBackground, t)!,
      heroGlow: Color.lerp(heroGlow, other.heroGlow, t)!,
      portraitBackdrop:
          Color.lerp(portraitBackdrop, other.portraitBackdrop, t)!,
    );
  }
}

extension PortfolioThemeX on BuildContext {
  PortfolioThemeTokens get tokens =>
      Theme.of(this).extension<PortfolioThemeTokens>() ??
      PortfolioThemeTokens.dark;
}
