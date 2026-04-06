import 'package:desktop_template/core/constants/app_colors.dart';
import 'package:desktop_template/features/navigation/logic/navigation_cubit.dart';
import 'package:desktop_template/features/navigation/logic/navigation_state.dart';
import 'package:desktop_template/features/navigation/presentation/widgets/layout_top_bar.dart';
import 'package:desktop_template/features/analytics/presentation/pages/analytics_page.dart';
import 'package:desktop_template/features/dashboard/presentation/pages/dashboard_page.dart';
import 'package:desktop_template/features/settings/presentation/pages/settings_page.dart';
import 'package:desktop_template/features/users/presentation/pages/users_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../widgets/side_menu.dart';

class MainLayout extends StatelessWidget {
  const MainLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NavigationCubit, NavigationState>(
      builder: (context, state) {
        final isDark = state.isDarkMode;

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
                        color: isDark ? AppColors.backgroundDark : AppColors.background,
                        child: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 300),
                          transitionBuilder: (child, anim) => FadeTransition(opacity: anim, child: child),
                          child: _getPage(state.selectedIndex),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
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
