import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:desktop_template/core/services/toast_service.dart';
import 'navigation_state.dart';

class NavigationCubit extends Cubit<NavigationState> {
  NavigationCubit({bool initialDark = false})
      : super(NavigationState(isDarkMode: initialDark));

  void setIndex(int index) {
    emit(state.copyWith(selectedIndex: index));
  }

  void toggleSidebar() {
    emit(state.copyWith(isSidebarCollapsed: !state.isSidebarCollapsed));
  }

  Future<void> toggleTheme(bool value) async {
    emit(state.copyWith(isDarkMode: value));

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isDarkMode', value);
  }

  void login(String email, String password) {
    // Simulate API call
    emit(state.copyWith(isLoggedIn: true));
  }

  void logout(BuildContext context) {
    emit(state.copyWith(isLoggedIn: false, selectedIndex: 0));

    ToastService.showInfo(
      context: context,
      title: "Signed Out",
      description: "You have successfully signed out.",
    );
  }
}
