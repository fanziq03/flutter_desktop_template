import 'package:flutter/material.dart';

// Simulating MVVM without "heavy" state management libraries.
// This class holds the specific state for the Settings Page.
class SettingsViewModel {
  // Notifier for a Switch (e.g., Email Notifications)
  final ValueNotifier<bool> emailNotifications = ValueNotifier(true);

  // Notifier for a Switch (e.g., Dark Mode)
  final ValueNotifier<bool> darkMode = ValueNotifier(false);

  void toggleEmail(bool value) {
    emailNotifications.value = value;
    // Example: Call API to save preference
  }

  void toggleDarkMode(bool value) {
    darkMode.value = value;
    // Example: Update ThemeProvider (if this was a real feature)
  }

  // Clean up when the page is disposed
  void dispose() {
    emailNotifications.dispose();
    darkMode.dispose();
  }
}
