import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsViewModel {
  final ValueNotifier<bool> emailNotifications = ValueNotifier(true);
  
  // Only for UI interaction, the logic sits in MainViewModel
  final ValueNotifier<bool> darkMode = ValueNotifier(false);

  // Load local settings when page opens
  Future<void> loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    // Default to 'true' if no save found
    emailNotifications.value = prefs.getBool('email_pref') ?? true; // Shared Preferences
  }

  void toggleEmail(bool value) async {
    // 1. Update UI immediately
    emailNotifications.value = value;
    
    // 2. Save to disk locally
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('email_pref', value);
  }

  void toggleDarkMode(bool value) {
    darkMode.value = value;
  }

  void dispose() {
    emailNotifications.dispose();
    darkMode.dispose();
  }
}