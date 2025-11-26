import 'package:desktop_template/core/constants.dart';
import 'package:desktop_template/views/layout/viewmodels/main_viewmodel.dart';
import 'package:flutter/material.dart';

class SideMenuItem extends StatelessWidget {
  final MainViewModel viewModel;
  final String title;
  final IconData icon;
  final int index;
  final bool isCollapsed;
  final bool isDark;
  final bool showContent;
  final bool isAction;
  
  final double horizontalMargin;
  final double anchorWidth;

  const SideMenuItem({
    super.key,
    required this.viewModel,
    required this.title,
    required this.icon,
    required this.index,
    required this.isCollapsed,
    required this.isDark,
    required this.showContent,
    this.isAction = false,
    this.horizontalMargin = 10.0,
    this.anchorWidth = 58.0,
  });

  @override
  Widget build(BuildContext context) {
    final bool isActive = viewModel.selectedIndex == index && !isAction;

    return Container(
      margin: EdgeInsets.symmetric(vertical: 4, horizontal: horizontalMargin),
      height: 50,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: isAction 
            ? () => viewModel.logout(context) 
            : () => viewModel.setIndex(index),
          borderRadius: BorderRadius.circular(12),
          hoverColor: (isDark ? AppColors.primaryLight : AppColors.primary).withOpacity(0.1),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            decoration: BoxDecoration(
              gradient: isActive
                  ? LinearGradient(
                      colors: [
                        isDark ? AppColors.primaryLight : AppColors.primary,
                        isDark ? AppColors.primary : AppColors.primaryLight, 
                      ],
                    )
                  : null,
              borderRadius: BorderRadius.circular(12),
              boxShadow: isActive
                  ? [
                      BoxShadow(
                        color: (isDark ? AppColors.primaryLight : AppColors.primary).withOpacity(0.3),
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
                  child: Center(
                    child: Icon(
                      icon, 
                      color: isActive 
                          ? Colors.white 
                          : (isDark ? Colors.white70 : Colors.grey.shade600), 
                      size: 22
                    ),
                  ),
                ),
                if (showContent)
                  Expanded(
                    child: Text(
                      title,
                      style: TextStyle(
                        color: isActive 
                            ? Colors.white 
                            : (isDark ? Colors.white70 : Colors.grey.shade700),
                        fontWeight: isActive ? FontWeight.w700 : FontWeight.normal,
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