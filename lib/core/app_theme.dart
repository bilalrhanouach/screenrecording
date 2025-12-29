import 'package:flutter/material.dart';

class AppColors {
  // Brand Colors
  static const Color primary = Color(0xFF00D06C); // Neon Green (New)
  static const Color secondary =
      Color(0xFF00FF66); // Keep for legacy/accents if needed

  // Backgrounds
  static const Color backgroundDark = Color(0xFF0A0E0C); // Deep Dark (New)
  static const Color surfaceDark = Color(0xFF1E1E1E); // Dark Surface (New)
  static const Color cardSurface = Color(0xFF1E1E1E); // Match surface for now

  // Text
  static const Color textPrimary = Colors.white;
  static const Color textSecondary = Color(0xFF9CA3AF); // Gray-400
  static const Color textDark = Color(0xFF1F1F1F);

  // Accents
  static const Color accentPurple = Color(0xFF7B61FF);
  static const Color accentOrange = Color(0xFFFF6B4A);
  static const Color accentBlue = Color(0xFF4A9EFF);
  static const Color destructiveRed = Color(0xFFEF4444); // Red-500

  static const Color error = Color(0xFFEF4444);
  static const Color warning = Color(0xFFF59E0B);
  static const Color info = Color(0xFF3B82F6);
}

class AppDimens {
  static const double radius = 16.0;
  // Deprecated: Use AppSpacings
}

class AppSpacings {
  static const double s4 = 4.0;
  static const double s8 = 8.0;
  static const double s12 = 12.0;
  static const double s16 = 16.0;
  static const double s24 = 24.0;
  static const double s32 = 32.0;
  static const double s48 = 48.0;
  static const double s64 = 64.0;
}

class AppTypography {
  static const TextStyle hero = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );

  static const TextStyle body = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  static const TextStyle bodyRegular = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.normal,
    color: AppColors.textSecondary,
  );

  static const TextStyle label = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle small = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.normal,
  );

  static const TextStyle mono = TextStyle(
    fontSize: 20,
    fontFamily: 'monospace',
    fontWeight: FontWeight.bold,
  );
}

class AppTheme {
  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.backgroundDark,
      primaryColor: AppColors.primary,

      colorScheme: const ColorScheme.dark(
        primary: AppColors.primary,
        secondary: AppColors.secondary,
        surface: AppColors.surfaceDark,
        background: AppColors.backgroundDark,
        error: AppColors.error,
        onPrimary: AppColors.backgroundDark, // Text on primary button
        onSurface: AppColors.textPrimary,
      ),

      useMaterial3: true,

      // Default Component Styles
      cardTheme: CardTheme(
        color: AppColors.surfaceDark,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimens.radius),
        ),
        elevation: 0, // We will use manual shadows
      ),

      iconTheme: const IconThemeData(
        color: AppColors.textPrimary,
      ),
    );
  }

  /// Returns a list of BoxShadows that simulates a "Colored Shadow" glow.
  /// [color] is the base color of the shadow (e.g., the card's color or primary color).
  /// [opacity] controls the intensity (default 0.15 for subtle, 0.3 for strong).
  /// [spread] increases the size of the glow.
  static List<BoxShadow> coloredShadow({
    required Color color,
    double opacity = 0.15,
    double blurRadius = 20.0,
    double spreadRadius = 0.0,
    Offset offset = const Offset(0, 8),
  }) {
    return [
      BoxShadow(
        color: color.withOpacity(opacity),
        blurRadius: blurRadius,
        spreadRadius: spreadRadius,
        offset: offset,
      ),
    ];
  }
}
