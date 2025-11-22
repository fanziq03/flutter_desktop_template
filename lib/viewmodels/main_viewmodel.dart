import 'package:flutter/material.dart';

class MainViewModel extends ChangeNotifier {
  int _selectedIndex = 0;
  bool _isSidebarCollapsed = false;

  // DARK MODE STATE
  bool _isDarkMode = false; // Default: Light Mode

  int get selectedIndex => _selectedIndex;
  bool get isSidebarCollapsed => _isSidebarCollapsed;
  bool get isDarkMode => _isDarkMode;

  final List<String> _titles = [
    "Dashboard Overview",
    "User Management",
    "System Analytics",
    "Global Settings",
  ];

  String get currentTitle => _titles[_selectedIndex];

  void setIndex(int index) {
    _selectedIndex = index;
    notifyListeners();
  }

  void toggleSidebar() {
    _isSidebarCollapsed = !_isSidebarCollapsed;
    notifyListeners();
  }

  // Function to switch theme
  void toggleTheme(bool value) {
    _isDarkMode = value;
    notifyListeners();
  }

  void logout(BuildContext context) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Logged Out")));
  }
}
