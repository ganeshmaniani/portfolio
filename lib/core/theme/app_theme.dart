import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../constants/app_constants.dart';
import 'app_colors.dart';

/// Builds Material 3 Light and Dark [ThemeData] matching Figma's Lato + K2D typography.
abstract final class AppTheme {
  static ThemeData get lightTheme => _buildTheme(
        brightness: Brightness.light,
        colorScheme: const ColorScheme.light(
          primary: AppColors.primary,
          onPrimary: Colors.white,
          secondary: AppColors.primaryDark,
          onSecondary: Colors.white,
          tertiary: AppColors.logoEnd,
          surface: AppColors.lightSurface,
          onSurface: AppColors.lightTextPrimary,
          error: AppColors.error,
          outline: AppColors.lightBorder,
        ),
        scaffoldBackground: AppColors.lightBackground,
        textPrimary: AppColors.lightTextPrimary,
        textSecondary: AppColors.lightTextSecondary,
        tokens: PortfolioThemeTokens.light,
      );

  static ThemeData get darkTheme => _buildTheme(
        brightness: Brightness.dark,
        colorScheme: const ColorScheme.dark(
          primary: AppColors.primary,
          onPrimary: Colors.white,
          secondary: AppColors.primaryDark,
          onSecondary: Colors.white,
          tertiary: AppColors.logoEnd,
          surface: AppColors.darkSurface,
          onSurface: AppColors.darkTextPrimary,
          error: AppColors.error,
          outline: AppColors.darkBorder,
        ),
        scaffoldBackground: AppColors.darkBackground,
        textPrimary: AppColors.darkTextPrimary,
        textSecondary: AppColors.darkTextSecondary,
        tokens: PortfolioThemeTokens.dark,
      );

  static ThemeData _buildTheme({
    required Brightness brightness,
    required ColorScheme colorScheme,
    required Color scaffoldBackground,
    required Color textPrimary,
    required Color textSecondary,
    required PortfolioThemeTokens tokens,
  }) {
    final baseText = brightness == Brightness.dark
        ? ThemeData.dark().textTheme
        : ThemeData.light().textTheme;

    TextStyle heading(
      TextStyle? base, {
      FontWeight weight = FontWeight.w700,
      double? spacing,
    }) {
      return GoogleFonts.lato(
        textStyle: base,
        color: textPrimary,
        fontWeight: weight,
        letterSpacing: spacing,
      );
    }

    TextStyle body(TextStyle? base, {Color? color, double? height}) {
      return GoogleFonts.lato(
        textStyle: base,
        color: color ?? textPrimary,
        height: height,
      );
    }

    final textTheme = TextTheme(
      displayLarge: heading(baseText.displayLarge,
          weight: FontWeight.w900, spacing: 0.6),
      displayMedium: heading(baseText.displayMedium,
          weight: FontWeight.w800, spacing: 0.4),
      displaySmall: heading(baseText.displaySmall, weight: FontWeight.w700),
      headlineLarge:
          heading(baseText.headlineLarge, weight: FontWeight.w700, spacing: 0.6),
      headlineMedium: heading(baseText.headlineMedium, weight: FontWeight.w700),
      headlineSmall: heading(baseText.headlineSmall, weight: FontWeight.w700),
      titleLarge: heading(baseText.titleLarge, weight: FontWeight.w700),
      titleMedium: heading(baseText.titleMedium, weight: FontWeight.w700),
      titleSmall: heading(baseText.titleSmall, weight: FontWeight.w600),
      bodyLarge: body(baseText.bodyLarge, color: textSecondary, height: 1.7),
      bodyMedium: body(baseText.bodyMedium, color: textSecondary, height: 1.6),
      bodySmall: body(baseText.bodySmall, color: textSecondary, height: 1.5),
      labelLarge: body(baseText.labelLarge),
      labelMedium: body(baseText.labelMedium),
      labelSmall: body(baseText.labelSmall),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: scaffoldBackground,
      textTheme: textTheme,
      extensions: [tokens],
      dividerColor: tokens.border,
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(
          color: brightness == Brightness.dark
              ? AppColors.darkElevated
              : AppColors.lightSurface,
          borderRadius: BorderRadius.circular(AppRadii.sm),
          border: Border.all(color: tokens.border),
        ),
        textStyle: textTheme.labelMedium?.copyWith(color: textPrimary),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: tokens.cardBackground,
        hintStyle: body(baseText.bodyMedium, color: textSecondary),
        labelStyle: body(baseText.bodyMedium, color: textSecondary),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.md,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadii.sm),
          borderSide: BorderSide(color: tokens.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadii.sm),
          borderSide: BorderSide(color: tokens.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadii.sm),
          borderSide: BorderSide(color: colorScheme.primary, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadii.sm),
          borderSide: const BorderSide(color: AppColors.error),
        ),
      ),
      cardTheme: CardThemeData(
        color: tokens.cardBackground,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadii.lg),
          side: BorderSide(color: tokens.border),
        ),
      ),
    );
  }
}
