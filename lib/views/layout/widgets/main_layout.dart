import 'package:desktop_template/core/constants.dart';
import 'package:desktop_template/views/layout/viewmodels/main_viewmodel.dart';
import 'package:desktop_template/views/layout/widgets/layout_top_bar.dart';
import 'package:desktop_template/views/pages/analytics/analytics_page.dart';
import 'package:desktop_template/views/pages/dashboard/dashboard_page.dart';
import 'package:desktop_template/views/pages/settings/settings_page.dart';
import 'package:desktop_template/views/pages/users/users_page.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../side_menu.dart';

class MainLayout extends StatelessWidget {
  const MainLayout({super.key});

  @override
  Widget build(BuildContext context) {
    // The Simplest way: Watch the ViewModel. 
    // Any notifyListeners() re-renders this widget.
    final viewModel = Provider.of<MainViewModel>(context); 
    final isDark = viewModel.isDarkMode;

    return Scaffold(
      backgroundColor: isDark ? AppColors.backgroundDark : AppColors.background,
      body: Row(
        children: [
          const SideMenu(),
          
          Expanded(
            child: Column(
              children: [
                const LayoutTopBar(),
                
                Expanded(
                  child: Container(
                    // Ensures the background color matches theme
                    color: isDark ? AppColors.backgroundDark : AppColors.background,
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 300),
                      transitionBuilder: (child, anim) => FadeTransition(opacity: anim, child: child),
                      child: _getPage(viewModel.selectedIndex),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _getPage(int index) {
    switch (index) {
      case 0: return const DashboardPage(key: ValueKey(0));
      case 1: return const UsersPage(key: ValueKey(1));
      case 2: return const AnalyticsPage(key: ValueKey(2));
      case 3: return const SettingsPage(key: ValueKey(3));
      default: return const DashboardPage(key: ValueKey(0));
    }
  }
}