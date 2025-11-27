import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// App color palette
class AppColors {
  AppColors._();

  static const Color primary = Color(0xFF0D47A1); // deep indigo
  static const Color secondary = Color(0xFFFF7043); // energetic orange
  static const Color background = Color(0xFFF5F7FB); // very light
  static const Color surface = Color(0xFFFFFFFF);
  static const Color error = Color(0xFFB00020);
  static const Color onPrimary = Colors.white;
  static const Color onBackground = Color(0xFF0B1B2B); // dark navy
}

// Text theme using two Google fonts: Poppins (headings) and Inter (body)
final TextTheme appTextTheme = TextTheme(
  // Headings use Poppins for a friendly, modern feel
  headlineLarge: GoogleFonts.poppins(fontSize: 32, fontWeight: FontWeight.w700, color: AppColors.onBackground),
  headlineMedium: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.w600, color: AppColors.onBackground),
  headlineSmall: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.w600, color: AppColors.onBackground),

  // Titles / labels use a balanced weight
  titleLarge: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.onBackground),
  titleMedium: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w500, color: AppColors.onBackground),
  titleSmall: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.onBackground),

  // Body text uses Inter for excellent legibility
  bodyLarge: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w400, color: AppColors.onBackground),
  bodyMedium: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w400, color: AppColors.onBackground),
  bodySmall: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w400, color: AppColors.onBackground),

  // Buttons, captions, overline
  labelLarge: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.onPrimary),
  labelSmall: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.onPrimary),
);

// The main ThemeData for the app
final ThemeData appTheme = ThemeData(
  colorScheme: const ColorScheme(
    brightness: Brightness.light,
    primary: AppColors.primary,
    onPrimary: AppColors.onPrimary,
    secondary: AppColors.secondary,
    onSecondary: AppColors.onPrimary,
    error: AppColors.error,
    onError: Colors.white,
    surface: AppColors.surface,
    onSurface: AppColors.onBackground,
  ),
  primaryColor: AppColors.primary,
  scaffoldBackgroundColor: AppColors.background,
  visualDensity: VisualDensity.adaptivePlatformDensity,
  textTheme: appTextTheme,
  appBarTheme: AppBarTheme(
    backgroundColor: AppColors.primary,
    elevation: 0,
    centerTitle: true,
    titleTextStyle: appTextTheme.titleLarge?.copyWith(color: AppColors.onPrimary),
    iconTheme: const IconThemeData(color: AppColors.onPrimary),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: AppColors.primary,
      foregroundColor: AppColors.onPrimary,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      textStyle: appTextTheme.labelLarge,
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
    ),
  ),
  outlinedButtonTheme: OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      foregroundColor: AppColors.primary,
      side: const BorderSide(color: AppColors.primary),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      textStyle: appTextTheme.labelLarge?.copyWith(color: AppColors.primary),
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 18),
    ),
  ),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: AppColors.surface,
    contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
    hintStyle: appTextTheme.bodySmall?.copyWith(color: AppColors.onBackground.withOpacity(0.6)),
  ),
  cardTheme: CardThemeData(
    color: AppColors.surface,
    elevation: 2,
    margin: const EdgeInsets.all(8),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
  ),
  iconTheme: const IconThemeData(color: AppColors.primary),
  snackBarTheme: const SnackBarThemeData(
    // snackbars on primary background
    behavior: SnackBarBehavior.floating,
  ),
);

/// ---------------------------------------------------------------------------
/// DARK THEME (simple version, can be styled later)
/// ---------------------------------------------------------------------------
final ThemeData darkTheme = ThemeData.dark().copyWith(
  colorScheme: const ColorScheme.dark(
    primary: AppColors.primary,
    secondary: AppColors.secondary,
    surface: Color(0xFF1C1C1E),
  ),
  textTheme: GoogleFonts.interTextTheme(ThemeData.dark().textTheme),
);
