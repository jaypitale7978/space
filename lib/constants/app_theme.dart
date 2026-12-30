
import 'package:flutter/material.dart';
import 'AppColors.dart';
import 'app_typography.dart';

class AppTheme {
  AppTheme._();

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,

      scaffoldBackgroundColor: AppColors.background,

      colorScheme: const ColorScheme.dark(
        primary: AppColors.primary,
        onPrimary: AppColors.primaryForeground,
        secondary: AppColors.accent,
        onSecondary: AppColors.accentForeground,
        surface: AppColors.card,
        onSurface: AppColors.foreground,
        error: AppColors.destructive,
        onError: AppColors.destructiveForeground,
      ),

      textTheme: TextTheme(
        displayLarge: AppTypography.displayLarge.copyWith(
          color: AppColors.foreground,
        ),
        displayMedium: AppTypography.displayMedium.copyWith(
          color: AppColors.foreground,
        ),
        displaySmall: AppTypography.displaySmall.copyWith(
          color: AppColors.foreground,
        ),
        headlineLarge: AppTypography.headlineLarge.copyWith(
          color: AppColors.foreground,
        ),
        headlineMedium: AppTypography.headlineMedium.copyWith(
          color: AppColors.foreground,
        ),
        headlineSmall: AppTypography.headlineSmall.copyWith(
          color: AppColors.foreground,
        ),
        titleLarge: AppTypography.titleLarge.copyWith(
          color: AppColors.foreground,
        ),
        titleMedium: AppTypography.titleMedium.copyWith(
          color: AppColors.foreground,
        ),
        titleSmall: AppTypography.titleSmall.copyWith(
          color: AppColors.foreground,
        ),
        bodyLarge: AppTypography.bodyLarge.copyWith(
          color: AppColors.foreground,
        ),
        bodyMedium: AppTypography.bodyMedium.copyWith(
          color: AppColors.mutedForeground,
        ),
        bodySmall: AppTypography.bodySmall.copyWith(
          color: AppColors.mutedForeground,
        ),
        labelLarge: AppTypography.labelLarge.copyWith(
          color: AppColors.foreground,
        ),
        labelMedium: AppTypography.labelMedium.copyWith(
          color: AppColors.mutedForeground,
        ),
        labelSmall: AppTypography.labelSmall.copyWith(
          color: AppColors.mutedForeground,
        ),

      ),

      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.foreground,
        elevation: 0,
        centerTitle: false,
      ),

      cardTheme: CardThemeData(
        color: AppColors.card,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: AppColors.border),
        ),
      ),

      dividerColor: AppColors.border,
    );
  }
}
