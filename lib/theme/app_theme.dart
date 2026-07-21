import 'package:flutter/material.dart';

/// Centralized color definitions for the Liquid Glass Dark UI system.
class AppColors {
  // Base Obsidian & Liquid Dark Surfaces
  static const Color darkBackground = Color(0xFF0A0A0C);
  static const Color darkSurface = Color(0xFF141418);
  static const Color darkCard = Color(0xFF1B1B22);
  static const Color darkGlass = Color(0xFF252530);

  // Glass stroke & border
  static final Color glassBorder = Colors.white.withValues(alpha: 0.12);
  static final Color glassBorderHighlight = Colors.white.withValues(alpha: 0.25);

  // Vibrant Neon Accents
  static const Color neonLime = Color(0xFFD4FE37); // Electric Lime (#D4FE37)
  static const Color neonCyan = Color(0xFF56E3CE);
  static const Color neonPink = Color(0xFFFF6584);
  static const Color neonPurple = Color(0xFFA88BEB);
  static const Color neonAmber = Color(0xFFFFB800);
  static const Color neonBlue = Color(0xFF4A90E2);

  // Text Colors
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFF9E9EA8);
  static const Color textMuted = Color(0xFF6E6E78);

  // Category Palette
  static const Color categoryFood = Color(0xFFD4FE37);
  static const Color categoryTransport = Color(0xFF56E3CE);
  static const Color categoryEntertainment = Color(0xFF4A90E2);
  static const Color categoryHealth = Color(0xFFFF6584);
  static const Color categoryUtilities = Color(0xFFFFB800);
  static const Color categoryShopping = Color(0xFFA88BEB);

  // Backward compatibility aliases
  static const Color navy = darkBackground;
  static const Color teal = neonLime;
  static const Color skyBlue = neonCyan;
  static const Color beige = darkSurface;
  static const Color white = Color(0xFFFFFFFF);
}

class AppGradients {
  /// The signature iridescent balance card gradient from the reference design.
  static const LinearGradient liquidCard = LinearGradient(
    colors: [
      Color(0xFFC5FA49), // Mint Lime
      Color(0xFF92F0EC), // Soft Cyan
      Color(0xFF7D94F6), // Periwinkle Blue
      Color(0xFFB88EF8), // Soft Violet
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  /// Frosted glass subtle stroke fill
  static final LinearGradient darkGlass = LinearGradient(
    colors: [
      Colors.white.withValues(alpha: 0.10),
      Colors.white.withValues(alpha: 0.03),
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient hero = liquidCard;
  static final LinearGradient accent = darkGlass;
}

class AppTheme {
  static ThemeData darkTheme() {
    final baseScheme = ColorScheme.fromSeed(
      seedColor: AppColors.neonLime,
      brightness: Brightness.dark,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: baseScheme.copyWith(
        primary: AppColors.neonLime,
        secondary: AppColors.neonCyan,
        surface: AppColors.darkSurface,
        onPrimary: Colors.black,
        onSecondary: Colors.black,
        onSurface: AppColors.textPrimary,
      ),
      scaffoldBackgroundColor: AppColors.darkBackground,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        foregroundColor: AppColors.textPrimary,
        centerTitle: false,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
      ),
      textTheme: const TextTheme(
        headlineLarge: TextStyle(
          fontWeight: FontWeight.w800,
          color: AppColors.textPrimary,
          letterSpacing: -1,
        ),
        headlineMedium: TextStyle(
          fontWeight: FontWeight.w700,
          color: AppColors.textPrimary,
        ),
        headlineSmall: TextStyle(
          fontWeight: FontWeight.w700,
          color: AppColors.textPrimary,
        ),
        titleLarge: TextStyle(
          fontWeight: FontWeight.w700,
          color: AppColors.textPrimary,
        ),
        titleMedium: TextStyle(
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
        bodyLarge: TextStyle(color: AppColors.textPrimary),
        bodyMedium: TextStyle(color: AppColors.textSecondary),
        bodySmall: TextStyle(color: AppColors.textMuted),
        labelLarge: TextStyle(
          color: Colors.black,
          fontWeight: FontWeight.w700,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.neonLime,
          foregroundColor: Colors.black,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          textStyle: const TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 16,
          ),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.neonLime,
          foregroundColor: Colors.black,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          textStyle: const TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 16,
          ),
        ),
      ),
      cardTheme: CardThemeData(
        color: AppColors.darkCard,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.darkCard,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: AppColors.glassBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: AppColors.glassBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: const BorderSide(color: AppColors.neonLime, width: 1.5),
        ),
        labelStyle: const TextStyle(color: AppColors.textSecondary),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: Colors.transparent,
        selectedItemColor: AppColors.neonLime,
        unselectedItemColor: AppColors.textMuted,
        showUnselectedLabels: false,
        type: BottomNavigationBarType.fixed,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppColors.darkCard,
        contentTextStyle: const TextStyle(color: AppColors.textPrimary),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: AppColors.darkGlass,
        selectedColor: AppColors.neonLime,
        labelStyle: const TextStyle(
          color: AppColors.textPrimary,
          fontWeight: FontWeight.w600,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: AppColors.glassBorder),
        ),
      ),
    );
  }

  // Alias lightTheme to darkTheme to enforce the sleek liquid dark look across the app
  static ThemeData lightTheme() => darkTheme();
}


