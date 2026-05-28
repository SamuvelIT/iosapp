import 'package:flutter/material.dart';

class ClinicalClarity {
  // Brand & Style Colors
  static const Color primary = Color(0xFF002551); // Deep Hospital Blue
  static const Color secondary = Color(0xFF006970); // Calming Teal
  static const Color secondaryContainer = Color(0xFF9DF0F8);
  static const Color onSecondaryContainer = Color(0xFF026F77);
  
  static const Color background = Color(0xFFF9F9FE);
  static const Color surface = Color(0xFFF9F9FE);
  static const Color surfaceContainerLowest = Color(0xFFFFFFFF);
  static const Color surfaceContainerLow = Color(0xFFF4F3F9);
  static const Color surfaceContainer = Color(0xFFEEEDF3);
  static const Color surfaceContainerHigh = Color(0xFFE8E7ED);
  static const Color surfaceContainerHighest = Color(0xFFE2E2E7);
  
  static const Color onSurface = Color(0xFF1A1C20);
  static const Color onSurfaceVariant = Color(0xFF434750);
  static const Color outline = Color(0xFF737781);
  static const Color outlineVariant = Color(0xFFC3C6D1);
  static const Color surfaceBorder = Color(0xFFE2E8F0);
  static const Color surfaceMuted = Color(0xFFF8FAFC);
  
  // Semantic Colors
  static const Color emergencyRed = Color(0xFFE11D48);
  static const Color successGreen = Color(0xFF059669);
  static const Color infoBlue = Color(0xFF2563EB);
  static const Color warningAmber = Color(0xFFD97706);

  // Border Radii
  static const double radiusSmall = 4.0; // 0.25rem
  static const double radiusDefault = 8.0; // 0.5rem
  static const double radiusLarge = 16.0; // 1.0rem
  static const double radiusXLarge = 24.0; // 1.5rem

  // Elevation Shadows
  static List<BoxShadow> get ambientShadow => [
    BoxShadow(
      color: primary.withValues(alpha: 0.08),
      blurRadius: 24.0,
      offset: const Offset(0, 10),
    ),
  ];

  // Custom border decoration for flat organized "folder" look
  static Border get folderBorder => Border.all(
    color: surfaceBorder,
    width: 1.0,
  );

  // ThemeData Creator
  static ThemeData get themeData {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: background,
      colorScheme: ColorScheme.light(
        primary: primary,
        secondary: secondary,
        secondaryContainer: secondaryContainer,
        onSecondaryContainer: onSecondaryContainer,
        surface: surfaceContainerLowest,
        onSurface: onSurface,
        onSurfaceVariant: onSurfaceVariant,
        outline: outline,
        outlineVariant: outlineVariant,
        error: emergencyRed,
      ),
      fontFamily: 'Inter', // Default body font
      textTheme: const TextTheme(
        // Display Large (Manrope 48px)
        displayLarge: TextStyle(
          fontFamily: 'Manrope',
          fontSize: 48,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.02,
          height: 1.16,
          color: primary,
        ),
        // Headline Large (Manrope 32px)
        headlineLarge: TextStyle(
          fontFamily: 'Manrope',
          fontSize: 32,
          fontWeight: FontWeight.w600,
          height: 1.25,
          color: primary,
        ),
        // Headline Medium (Manrope 24px)
        headlineMedium: TextStyle(
          fontFamily: 'Manrope',
          fontSize: 24,
          fontWeight: FontWeight.w600,
          height: 1.33,
          color: primary,
        ),
        // Body Large (Inter 18px)
        bodyLarge: TextStyle(
          fontFamily: 'Inter',
          fontSize: 18,
          fontWeight: FontWeight.w400,
          height: 1.5,
          color: onSurface,
        ),
        // Body Medium (Inter 16px)
        bodyMedium: TextStyle(
          fontFamily: 'Inter',
          fontSize: 16,
          fontWeight: FontWeight.w400,
          height: 1.5,
          color: onSurface,
        ),
        // Body Small (Inter 14px)
        bodySmall: TextStyle(
          fontFamily: 'Inter',
          fontSize: 14,
          fontWeight: FontWeight.w400,
          height: 1.42,
          color: onSurfaceVariant,
        ),
        // Label Large/Medium (Inter 14px w600)
        labelLarge: TextStyle(
          fontFamily: 'Inter',
          fontSize: 14,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.01,
          color: primary,
        ),
        // Label Small (Inter 12px w500)
        labelSmall: TextStyle(
          fontFamily: 'Inter',
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: onSurfaceVariant,
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: surfaceContainerLowest,
        elevation: 0,
        iconTheme: IconThemeData(color: primary),
        titleTextStyle: TextStyle(
          fontFamily: 'Manrope',
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: primary,
        ),
      ),
      buttonTheme: const ButtonThemeData(
        buttonColor: primary,
        textTheme: ButtonTextTheme.primary,
      ),
      cardTheme: CardThemeData(
        color: surfaceContainerLowest,
        elevation: 0,
        shape: RoundedRectangleBorder(
          side: const BorderSide(color: surfaceBorder, width: 1.0),
          borderRadius: BorderRadius.circular(radiusLarge),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surfaceContainerLowest,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 14.0),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusLarge),
          borderSide: const BorderSide(color: surfaceBorder, width: 1.0),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusLarge),
          borderSide: const BorderSide(color: surfaceBorder, width: 1.0),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusLarge),
          borderSide: const BorderSide(color: primary, width: 2.0),
        ),
      ),
    );
  }
}
