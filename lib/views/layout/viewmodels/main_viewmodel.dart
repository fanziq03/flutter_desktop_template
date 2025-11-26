import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:desktop_template/core/utils/toast_service.dart';

class MainViewModel extends ChangeNotifier {
  int _selectedIndex = 0;
  bool _isSidebarCollapsed = false;
  bool _isDarkMode = false;

  int get selectedIndex => _selectedIndex;
  bool get isSidebarCollapsed => _isSidebarCollapsed;
  bool get isDarkMode => _isDarkMode;

  bool _isLoggedIn = false; // NEW
  bool get isLoggedIn => _isLoggedIn; // NEW

  final List<String> _titles = [
    "Dashboard Overview",
    "User Management",
    "System Analytics",
    "Global Settings"
  ];

  String get currentTitle => _titles[_selectedIndex];

  MainViewModel({bool initialDark = false}) {
    _isDarkMode = initialDark;
  }

  void setIndex(int index) {
    _selectedIndex = index;
    notifyListeners(); 
  }

  void toggleSidebar() {
    _isSidebarCollapsed = !_isSidebarCollapsed;
    notifyListeners();
  }

  Future<void> toggleTheme(bool value, BuildContext context) async {
    _isDarkMode = value;
    notifyListeners(); // Instant UI Update
    
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isDarkMode', value);

    if (!context.mounted) return;
  }

  void login(String email, String password) {
    // Simulate API call
    _isLoggedIn = true;
    notifyListeners(); 
  }

  void logout(BuildContext context) {
    _isLoggedIn = false; // Reset state
    _selectedIndex = 0; // Reset navigation
    notifyListeners(); 
    
    // Your Toast
    ToastService.showInfo(
      context: context, 
      title: "Signed Out", 
      description: "You have successfully signed out."
    );
  }
}