import 'package:desktop_template/core/constants.dart';
import 'package:desktop_template/views/layout/viewmodels/main_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LayoutTopBar extends StatelessWidget {
  const LayoutTopBar({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<MainViewModel>(context);
    final isDark = viewModel.isDarkMode;

    return Container(
      height: 70,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      decoration: BoxDecoration(
        color: isDark ? AppColors.surfaceDark : Colors.white,
        border: Border(
          bottom: BorderSide(
            color: isDark ? AppColors.borderDark : Colors.grey.shade200,
          ),
        ),
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: viewModel.toggleSidebar,
            icon: Icon(
              viewModel.isSidebarCollapsed ? Icons.menu : Icons.menu_open,
              color: isDark ? Colors.white70 : Colors.grey[700],
            ),
          ),
          const SizedBox(width: 20),
          Text(
            viewModel.currentTitle,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimary,
            ),
          ),
          const Spacer(),
          const CircleAvatar(
            backgroundColor: AppColors.primary,
            child: Text("A", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}