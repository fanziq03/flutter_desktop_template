import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants.dart';
import '../../viewmodels/main_viewmodel.dart';
import 'side_menu.dart';
import '../pages/dashboard/dashboard_page.dart';
import '../pages/users/users_page.dart';
import '../pages/settings/settings_page.dart';

class MainLayout extends StatelessWidget {
  const MainLayout({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<MainViewModel>(context);
    final isDark = viewModel.isDarkMode;

    Widget getPage() {
      switch (viewModel.selectedIndex) {
        case 0:
          return const DashboardPage(key: ValueKey(0));
        case 1:
          return const UsersPage(key: ValueKey(1));
        case 2:
          return const Center(
            key: ValueKey(2),
            child: Text("Analytics Coming Soon"),
          );
        case 3:
          return const SettingsPage(key: ValueKey(3));
        default:
          return const DashboardPage(key: ValueKey(0));
      }
    }

    return Scaffold(
      backgroundColor: isDark ? AppColors.backgroundDark : AppColors.background,
      body: Row(
        children: [
          const SideMenu(),
          Expanded(
            child: Column(
              children: [
                Container(
                  height: 70,
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  decoration: BoxDecoration(
                    color: isDark ? AppColors.surfaceDark : Colors.white,
                    border: Border(
                      bottom: BorderSide(
                        color: isDark
                            ? AppColors.borderDark
                            : Colors.grey.shade200,
                      ),
                    ),
                  ),
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: viewModel.toggleSidebar,
                        icon: Icon(
                          viewModel.isSidebarCollapsed
                              ? Icons.menu
                              : Icons.menu_open,
                          color: isDark ? Colors.white70 : Colors.grey[700],
                        ),
                      ),
                      const SizedBox(width: 20),
                      Text(
                        viewModel.currentTitle,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: isDark
                              ? AppColors.textPrimaryDark
                              : AppColors.textPrimary,
                        ),
                      ),
                      const Spacer(),
                      const CircleAvatar(
                        backgroundColor: AppColors.primary,
                        child: Text("A", style: TextStyle(color: Colors.white)),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Container(
                    color: isDark
                        ? AppColors.backgroundDark
                        : AppColors.background,
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 300),
                      switchInCurve: Curves.easeOut,
                      switchOutCurve: Curves.easeIn,
                      transitionBuilder:
                          (Widget child, Animation<double> animation) {
                            return FadeTransition(
                              opacity: animation,
                              child: child,
                            );
                          },
                      child: getPage(),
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
}
