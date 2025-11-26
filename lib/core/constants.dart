import 'package:flutter/material.dart';

class AppColors {
  // --- Brand Colors ---
  static const Color primary = Color(0xFF7367F0);
  static const Color primaryDark = Color(0xFF6200EE);
  static const Color primaryLight = Color(0xFFA8A1F9);

  // --- Light Mode Defaults ---
  static const Color background = Color.fromARGB(255, 248, 248, 250);
  static const Color surface = Colors.white;
  static const Color textPrimary = Color(0xFF1E293B);
  static const Color textSecondary = Color(0xFF64748B);
  static const Color border = Color(0xFFE2E8F0);

  // --- Dark Mode Defaults ---
  static const Color backgroundDark = Color(0xFF0F172A);
  static const Color surfaceDark = Color(0xFF1E293B);
  static const Color textPrimaryDark = Color(0xFFF1F5F9);
  static const Color textSecondaryDark = Color(0xFF94A3B8);
  static const Color borderDark = Color(0xFF334155);

  // --- Functional ---
  static const Color danger = Color(0xFFEF4444);
  static const Color success = Color(0xFF22C55E);

  // --- INPUT FIELDS ---
  // Light Mode
  static const Color inputFill = Color(0xFFFAFAFA); // Colors.grey[50]
  static const Color inputBorder = Color(0xFFE0E0E0); // Colors.grey[300]
  static const Color inputHint = Color(0x42000000);   // Colors.black26
  static const Color inputLabel = Color(0xDD000000);  // Colors.black87

  // Dark Mode
  static const Color inputFillDark = backgroundDark; // Matches bg
  static const Color inputBorderDark = borderDark;
  static const Color inputHintDark = Colors.white24;
  static const Color inputLabelDark = Colors.white70;
}