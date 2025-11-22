import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants.dart';
import '../../viewmodels/main_viewmodel.dart';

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
          _buildHeader(isCollapsed, isDark),

          const SizedBox(height: 10),

          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              clipBehavior: Clip.antiAlias,
              children: [
                _buildNavItem(
                  context,
                  viewModel,
                  "Dashboard",
                  Icons.grid_view_rounded,
                  0,
                  isCollapsed,
                  isDark,
                ),
                _buildNavItem(
                  context,
                  viewModel,
                  "Employees",
                  Icons.group_outlined,
                  1,
                  isCollapsed,
                  isDark,
                ),
                _buildNavItem(
                  context,
                  viewModel,
                  "Analytics",
                  Icons.analytics_outlined,
                  2,
                  isCollapsed,
                  isDark,
                ),
                _buildNavItem(
                  context,
                  viewModel,
                  "Settings",
                  Icons.settings_outlined,
                  3,
                  isCollapsed,
                  isDark,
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
                _buildNavItem(
                  context,
                  viewModel,
                  "Sign Out",
                  Icons.logout_rounded,
                  -1,
                  isCollapsed,
                  isDark,
                  isAction: true,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(bool isCollapsed, bool isDark) {
    return SizedBox(
      height: 90,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        physics: const NeverScrollableScrollPhysics(),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SizedBox(width: horizontalMargin),
            SizedBox(
              width: anchorWidth,
              child: Center(
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        isDark ? AppColors.primaryLight : AppColors.primary,
                        isDark ? AppColors.primary : AppColors.primaryLight,
                      ],
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.spa, color: Colors.white, size: 22),
                ),
              ),
            ),
            if (_showContent) ...[
              Padding(
                padding: const EdgeInsets.only(left: 10.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "MyDashboard",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: isDark
                            ? AppColors.textPrimaryDark
                            : AppColors.textPrimary,
                      ),
                      maxLines: 1,
                    ),
                    Text(
                      "Workspace",
                      style: TextStyle(
                        color: isDark
                            ? AppColors.textSecondaryDark
                            : AppColors.textSecondary,
                        fontSize: 12,
                      ),
                      maxLines: 1,
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(
    BuildContext context,
    MainViewModel vm,
    String title,
    IconData icon,
    int index,
    bool isCollapsed,
    bool isDark, {
    bool isAction = false,
  }) {
    final bool isActive = vm.selectedIndex == index && !isAction;

    Color textColor;
    Color iconColor;

    if (isActive) {
      // Active state is ALWAYS White text/icon (on purple background)
      textColor = Colors.white;
      iconColor = Colors.white;
    } else {
      // Inactive state: Dark Grey in Light Mode, White-ish in Dark Mode
      textColor = isDark ? Colors.white70 : Colors.grey.shade700;
      iconColor = isDark ? Colors.white70 : Colors.grey.shade600;
    }

    return Container(
      margin: EdgeInsets.symmetric(vertical: 4, horizontal: horizontalMargin),
      height: 50,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: isAction ? () => vm.logout(context) : () => vm.setIndex(index),
          borderRadius: BorderRadius.circular(12),
          hoverColor: (isDark ? AppColors.primaryLight : AppColors.primary)
              .withOpacity(0.1),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            decoration: BoxDecoration(
              gradient: isActive
                  ? LinearGradient(
                      colors: [
                        isDark ? AppColors.primaryLight : AppColors.primary,
                        isDark ? AppColors.primary : AppColors.primaryDark,
                      ],
                    )
                  : null,
              borderRadius: BorderRadius.circular(12),
              boxShadow: isActive
                  ? [
                      BoxShadow(
                        color:
                            (isDark
                                    ? AppColors.primaryLight
                                    : AppColors.primary)
                                .withOpacity(0.3),
                        blurRadius: 5,
                        offset: const Offset(0, 2),
                      ),
                    ]
                  : [],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(
                  width: anchorWidth,
                  child: Center(child: Icon(icon, color: iconColor, size: 22)),
                ),
                if (_showContent)
                  Expanded(
                    child: Text(
                      title,
                      style: TextStyle(
                        color: textColor,
                        fontWeight: isActive
                            ? FontWeight.w700
                            : FontWeight.normal,
                        fontSize: 14,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.clip,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
