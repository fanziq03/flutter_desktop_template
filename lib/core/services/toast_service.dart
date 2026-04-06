import 'package:flutter/material.dart';
import 'package:toastification/toastification.dart';
import 'package:desktop_template/core/constants/app_colors.dart';

class ToastService {
  static void showSuccess({
    required BuildContext context,
    required String title,
    String? description,
  }) {
    _show(
      context: context,
      title: title,
      description: description,
      type: ToastificationType.success,
      primaryColor: AppColors.success, 
      icon: Icons.check_circle_rounded,
    );
  }

  static void showError({
    required BuildContext context,
    required String title,
    String? description,
  }) {
    _show(
      context: context,
      title: title,
      description: description,
      type: ToastificationType.error,
      primaryColor: AppColors.danger, 
      icon: Icons.error_rounded,
    );
  }

  static void showInfo({
    required BuildContext context,
    required String title,
    String? description,
  }) {
    _show(
      context: context,
      title: title,
      description: description,
      type: ToastificationType.info,
      primaryColor: AppColors.primary, 
      icon: Icons.info_rounded,
    );
  }

  static void _show({
    required BuildContext context,
    required String title,
    String? description,
    required ToastificationType type,
    required Color primaryColor,
    required IconData icon,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final Color bgColor = isDark ? const Color(0xFF1E293B) : Colors.white;
    final Color textColor = isDark ? Colors.white : Colors.black87;

    toastification.show(
      context: context,
      type: type,
      style: ToastificationStyle.minimal,
      
      autoCloseDuration: const Duration(seconds: 4),
      
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      description: description != null ? Text(description) : null,
      
      alignment: Alignment.topRight,
      
      // Colors
      backgroundColor: bgColor,
      foregroundColor: textColor,
      primaryColor: primaryColor,

      // No border
      borderSide: BorderSide.none,
      
      // Clean Icon
      icon: Icon(icon, color: primaryColor),
      
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      borderRadius: BorderRadius.circular(12),

      showProgressBar: false, 
      closeButton: ToastCloseButton(),
      closeOnClick: false,
    );
  }
}
