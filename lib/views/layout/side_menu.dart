import 'package:desktop_template/core/constants.dart';
import 'package:desktop_template/views/layout/viewmodels/main_viewmodel.dart';
import 'package:desktop_template/views/layout/widgets/side_menu_header.dart';
import 'package:desktop_template/views/layout/widgets/side_menu_item.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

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
    final viewModel = Provider.of<MainViewModel>(context);
    final bool isCollapsed = viewModel.isSidebarCollapsed;
    final bool isDark = viewModel.isDarkMode;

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
                  viewModel: viewModel,
                  title: "Dashboard",
                  icon: Icons.grid_view_rounded,
                  index: 0,
                  isCollapsed: isCollapsed,
                  isDark: isDark,
                  showContent: _showContent,
                ),
                SideMenuItem(
                  viewModel: viewModel,
                  title: "Employees",
                  icon: Icons.group_outlined,
                  index: 1,
                  isCollapsed: isCollapsed,
                  isDark: isDark,
                  showContent: _showContent,
                ),
                SideMenuItem(
                  viewModel: viewModel,
                  title: "Analytics",
                  icon: Icons.analytics_outlined,
                  index: 2,
                  isCollapsed: isCollapsed,
                  isDark: isDark,
                  showContent: _showContent,
                ),
                SideMenuItem(
                  viewModel: viewModel,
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
                  viewModel: viewModel,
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
  }
}