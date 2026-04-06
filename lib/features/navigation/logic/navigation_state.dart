import 'package:equatable/equatable.dart';

class NavigationState extends Equatable {
  final int selectedIndex;
  final bool isSidebarCollapsed;
  final bool isDarkMode;
  final bool isLoggedIn;

  const NavigationState({
    this.selectedIndex = 0,
    this.isSidebarCollapsed = false,
    this.isDarkMode = false,
    this.isLoggedIn = false,
  });

  // Titles mapped to each index
  String get currentTitle {
    const titles = [
      "Dashboard Overview",
      "User Management",
      "System Analytics",
      "Global Settings",
    ];
    if (selectedIndex >= 0 && selectedIndex < titles.length) {
      return titles[selectedIndex];
    }
    return titles[0];
  }

  NavigationState copyWith({
    int? selectedIndex,
    bool? isSidebarCollapsed,
    bool? isDarkMode,
    bool? isLoggedIn,
  }) {
    return NavigationState(
      selectedIndex: selectedIndex ?? this.selectedIndex,
      isSidebarCollapsed: isSidebarCollapsed ?? this.isSidebarCollapsed,
      isDarkMode: isDarkMode ?? this.isDarkMode,
      isLoggedIn: isLoggedIn ?? this.isLoggedIn,
    );
  }

  @override
  List<Object?> get props => [selectedIndex, isSidebarCollapsed, isDarkMode, isLoggedIn];
}
