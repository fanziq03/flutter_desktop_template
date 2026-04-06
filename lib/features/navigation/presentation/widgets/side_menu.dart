import 'package:desktop_template/core/constants/app_colors.dart';
import 'package:desktop_template/features/navigation/logic/navigation_cubit.dart';
import 'package:desktop_template/features/navigation/logic/navigation_state.dart';
import 'package:desktop_template/features/navigation/presentation/widgets/side_menu_header.dart';
import 'package:desktop_template/features/navigation/presentation/widgets/side_menu_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SideMenu extends StatefulWidget {
  const SideMenu({super.key});

  @override
  State<SideMenu> createState() => _SideMenuState();
}

class _SideMenuState extends State<SideMenu> {
  bool _showContent = true;

  final double collapsedWidth = 80.0;
  final double expandedWidth = 280.0;
  final double horizontalMargin = 10.0;
  final double anchorWidth = 58.0;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NavigationCubit, NavigationState>(
      builder: (context, state) {
        final cubit = context.read<NavigationCubit>();
        final bool isCollapsed = state.isSidebarCollapsed;
        final bool isDark = state.isDarkMode;

        final Color menuBg = isDark ? AppColors.surfaceDark : Colors.white;
        final Color borderColor = isDark
            ? AppColors.borderDark
            : Colors.grey.shade200;
        final Color shadowColor = isDark
            ? Colors.black.withOpacity(0.3)
            : Colors.grey.shade100;

        if (isCollapsed && _showContent) _showContent = false;

        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOutCubic,
          width: isCollapsed ? collapsedWidth : expandedWidth,
          onEnd: () {
            if (!isCollapsed) setState(() => _showContent = true);
          },
          decoration: BoxDecoration(
            color: menuBg,
            border: Border(right: BorderSide(color: borderColor)),
            boxShadow: [BoxShadow(color: shadowColor, blurRadius: 10)],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SideMenuHeader(
                isCollapsed: isCollapsed,
                isDark: isDark,
                showContent: _showContent,
                horizontalMargin: horizontalMargin,
                anchorWidth: anchorWidth,
              ),

              const SizedBox(height: 10),

              Expanded(
                child: ListView(
                  padding: EdgeInsets.zero,
                  clipBehavior: Clip.antiAlias,
                  children: [
                    SideMenuItem(
                      cubit: cubit,
                      state: state,
                      title: "Dashboard",
                      icon: Icons.grid_view_rounded,
                      index: 0,
                      isCollapsed: isCollapsed,
                      isDark: isDark,
                      showContent: _showContent,
                    ),
                    SideMenuItem(
                      cubit: cubit,
                      state: state,
                      title: "Employees",
                      icon: Icons.group_outlined,
                      index: 1,
                      isCollapsed: isCollapsed,
                      isDark: isDark,
                      showContent: _showContent,
                    ),
                    SideMenuItem(
                      cubit: cubit,
                      state: state,
                      title: "Analytics",
                      icon: Icons.analytics_outlined,
                      index: 2,
                      isCollapsed: isCollapsed,
                      isDark: isDark,
                      showContent: _showContent,
                    ),
                    SideMenuItem(
                      cubit: cubit,
                      state: state,
                      title: "Settings",
                      icon: Icons.settings_outlined,
                      index: 3,
                      isCollapsed: isCollapsed,
                      isDark: isDark,
                      showContent: _showContent,
                    ),
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.only(bottom: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Divider(color: borderColor, indent: 10, endIndent: 10),
                    const SizedBox(height: 5),
                    SideMenuItem(
                      cubit: cubit,
                      state: state,
                      title: "Sign Out",
                      icon: Icons.logout_rounded,
                      index: -1,
                      isCollapsed: isCollapsed,
                      isDark: isDark,
                      showContent: _showContent,
                      isAction: true,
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
}
