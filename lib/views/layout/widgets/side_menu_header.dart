import 'package:desktop_template/core/constants.dart';
import 'package:flutter/material.dart';

class SideMenuHeader extends StatelessWidget {
  final bool isCollapsed;
  final bool isDark;
  final bool showContent;
  
  // Layout Constants (Passed from parent for consistency)
  final double horizontalMargin;
  final double anchorWidth;

  const SideMenuHeader({
    super.key,
    required this.isCollapsed,
    required this.isDark,
    required this.showContent,
    required this.horizontalMargin,
    required this.anchorWidth,
  });

  @override
  Widget build(BuildContext context) {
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
            if (showContent) ...[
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
}