import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'constants.dart';

// Light Theme
ThemeData appTheme() {
  return ThemeData.light().copyWith(
    scaffoldBackgroundColor: AppColors.background,
    textTheme: GoogleFonts.poppinsTextTheme().apply(
      bodyColor: AppColors.textPrimary,
      displayColor: AppColors.textPrimary,
    ),
    dividerColor: AppColors.border,
    iconTheme: const IconThemeData(color: AppColors.textSecondary),
    primaryColor: AppColors.primary,
    cardTheme: CardThemeData(
      color: AppColors.surface,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
  );
}

// NEW: Dark Theme
ThemeData appDarkTheme() {
  return ThemeData.dark().copyWith(
    scaffoldBackgroundColor: AppColors.backgroundDark,
    // Adjust font colors for dark mode
    textTheme: GoogleFonts.poppinsTextTheme().apply(
      bodyColor: AppColors.textPrimaryDark,
      displayColor: AppColors.textPrimaryDark,
    ),
    dividerColor: AppColors.borderDark,
    iconTheme: const IconThemeData(color: AppColors.textSecondaryDark),
    primaryColor: AppColors.primaryLight, // Lighter purple works better on dark
    cardTheme: CardThemeData(
      color: AppColors.surfaceDark,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: AppColors.borderDark),
      ),
    ),
  );
}
