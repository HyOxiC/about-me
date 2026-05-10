library;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';
import 'app_typography.dart';
import 'app_spacing.dart';

abstract final class AppTheme {
  // Light theme
  static ThemeData get light {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      textTheme: GoogleFonts.interTextTheme(
        _buildTextTheme(AppColors.onBackgroundLight),
      ),
      scaffoldBackgroundColor: AppColors.backgroundLight,
      colorScheme: const ColorScheme.light(
        primary: AppColors.brand,
        onPrimary: Colors.white,
        surface: AppColors.surfaceLight,
        onSurface: AppColors.onSurfaceLight,
        error: AppColors.error,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        foregroundColor: AppColors.onBackgroundLight,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        systemOverlayStyle: SystemUiOverlayStyle.dark,
        titleTextStyle: AppTypography.headlineMedium.copyWith(
          color: AppColors.onBackgroundLight,
        ),
      ),
      cardTheme: CardThemeData(
        color: AppColors.surfaceLight,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: AppSpacing.borderRadiusLg),
        margin: EdgeInsets.zero,
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: Colors.transparent,
        selectedItemColor: AppColors.brand,
        unselectedItemColor: AppColors.subtleLight,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
        selectedLabelStyle: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.dividerLight,
        thickness: 0.5,
        space: 0,
      ),
      iconTheme: const IconThemeData(color: AppColors.onSurfaceLight, size: 24),
      extensions: const [
        AppThemeExtension(
          subtle: AppColors.subtleLight,
          border: AppColors.borderLight,
          shimmerBase: Color(0xFFEDEFF3),
          shimmerHighlight: Color(0xFFF8F8F8),
          cardShadow: Color(0x12000000),
          glass: AppColors.glassLight,
          glassBorder: Color(0x10000000),
          surface2: Color(0xFFF5F6F8),
          cardGlow: Color(0x0F1F7AFF),
        ),
      ],
    );
  }

  // Dark theme
  static ThemeData get dark {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      textTheme: GoogleFonts.interTextTheme(
        _buildTextTheme(AppColors.onBackgroundDark),
      ),
      scaffoldBackgroundColor: AppColors.backgroundDark,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.brand,
        onPrimary: Colors.white,
        surface: AppColors.surfaceDark,
        onSurface: AppColors.onSurfaceDark,
        error: AppColors.error,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        foregroundColor: AppColors.onBackgroundDark,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        systemOverlayStyle: SystemUiOverlayStyle.light,
        titleTextStyle: AppTypography.headlineMedium.copyWith(
          color: AppColors.onBackgroundDark,
        ),
      ),
      cardTheme: CardThemeData(
        color: AppColors.surfaceDark,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: AppSpacing.borderRadiusLg),
        margin: EdgeInsets.zero,
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: Colors.transparent,
        selectedItemColor: AppColors.brand,
        unselectedItemColor: AppColors.subtleDark,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
        selectedLabelStyle: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.dividerDark,
        thickness: 0.5,
        space: 0,
      ),
      iconTheme: const IconThemeData(color: AppColors.onSurfaceDark, size: 24),
      extensions: const [
        AppThemeExtension(
          subtle: AppColors.subtleDark,
          border: AppColors.borderDark,
          shimmerBase: Color(0xFF161618),
          shimmerHighlight: Color(0xFF222225),
          cardShadow: Color(0x33000000),
          glass: AppColors.glassDark,
          glassBorder: AppColors.glassBorder,
          surface2: AppColors.surface2Dark,
          cardGlow: AppColors.brandGlow,
        ),
      ],
    );
  }

  static TextTheme _buildTextTheme(Color defaultColor) {
    return TextTheme(
      displayLarge: AppTypography.displayLarge.copyWith(color: defaultColor),
      displayMedium: AppTypography.displayMedium.copyWith(color: defaultColor),
      headlineLarge: AppTypography.headlineLarge.copyWith(color: defaultColor),
      headlineMedium: AppTypography.headlineMedium.copyWith(
        color: defaultColor,
      ),
      headlineSmall: AppTypography.headlineSmall.copyWith(color: defaultColor),
      titleLarge: AppTypography.titleLarge.copyWith(color: defaultColor),
      titleMedium: AppTypography.titleMedium.copyWith(color: defaultColor),
      bodyLarge: AppTypography.bodyLarge.copyWith(color: defaultColor),
      bodyMedium: AppTypography.bodyMedium.copyWith(color: defaultColor),
      bodySmall: AppTypography.bodySmall.copyWith(color: defaultColor),
      labelLarge: AppTypography.labelLarge.copyWith(color: defaultColor),
      labelSmall: AppTypography.labelSmall.copyWith(color: defaultColor),
    );
  }
}

class AppThemeExtension extends ThemeExtension<AppThemeExtension> {
  const AppThemeExtension({
    required this.subtle,
    required this.border,
    required this.shimmerBase,
    required this.shimmerHighlight,
    required this.cardShadow,
    required this.glass,
    required this.glassBorder,
    required this.surface2,
    required this.cardGlow,
  });

  final Color subtle;
  final Color border;
  final Color shimmerBase;
  final Color shimmerHighlight;
  final Color cardShadow;
  final Color glass;
  final Color glassBorder;
  final Color surface2;
  final Color cardGlow;

  @override
  AppThemeExtension copyWith({
    Color? subtle,
    Color? border,
    Color? shimmerBase,
    Color? shimmerHighlight,
    Color? cardShadow,
    Color? glass,
    Color? glassBorder,
    Color? surface2,
    Color? cardGlow,
  }) {
    return AppThemeExtension(
      subtle: subtle ?? this.subtle,
      border: border ?? this.border,
      shimmerBase: shimmerBase ?? this.shimmerBase,
      shimmerHighlight: shimmerHighlight ?? this.shimmerHighlight,
      cardShadow: cardShadow ?? this.cardShadow,
      glass: glass ?? this.glass,
      glassBorder: glassBorder ?? this.glassBorder,
      surface2: surface2 ?? this.surface2,
      cardGlow: cardGlow ?? this.cardGlow,
    );
  }

  @override
  AppThemeExtension lerp(covariant AppThemeExtension other, double t) {
    return AppThemeExtension(
      subtle: Color.lerp(subtle, other.subtle, t)!,
      border: Color.lerp(border, other.border, t)!,
      shimmerBase: Color.lerp(shimmerBase, other.shimmerBase, t)!,
      shimmerHighlight:
          Color.lerp(shimmerHighlight, other.shimmerHighlight, t)!,
      cardShadow: Color.lerp(cardShadow, other.cardShadow, t)!,
      glass: Color.lerp(glass, other.glass, t)!,
      glassBorder: Color.lerp(glassBorder, other.glassBorder, t)!,
      surface2: Color.lerp(surface2, other.surface2, t)!,
      cardGlow: Color.lerp(cardGlow, other.cardGlow, t)!,
    );
  }
}

extension AppThemeExtensionAccess on ThemeData {
  AppThemeExtension get ext => extension<AppThemeExtension>()!;
}
