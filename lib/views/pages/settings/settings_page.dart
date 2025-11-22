import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/constants.dart';
import '../../../../viewmodels/main_viewmodel.dart';
import 'settings_viewmodel.dart';
import 'widgets/setting_tile.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  final SettingsViewModel _viewModel = SettingsViewModel();

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final mainViewModel = Provider.of<MainViewModel>(context);
    final isDark = mainViewModel.isDarkMode;
    // DYNAMIC COLOR SELECTION
    final Color activePurple = isDark
        ? AppColors.primaryLight
        : AppColors.primary;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Text(
            "Global Preferences",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 30),

          ValueListenableBuilder<bool>(
            valueListenable: _viewModel.emailNotifications,
            builder: (context, value, child) {
              return SettingTile(
                title: "Email Notifications",
                subtitle: "Receive weekly digest and activity reports.",
                icon: Icons.mail_outline,
                trailing: Switch(
                  value: value,
                  activeColor: activePurple,
                  activeTrackColor: activePurple.withOpacity(0.4),
                  onChanged: _viewModel.toggleEmail,
                ),
              );
            },
          ),

          SettingTile(
            title: "Dark Mode Theme",
            subtitle: "Reduce eye strain with a softer look.",
            icon: Icons.dark_mode_outlined,
            trailing: Switch(
              value: mainViewModel.isDarkMode,
              activeColor: activePurple,
              activeTrackColor: activePurple.withOpacity(0.4),
              onChanged: (val) => mainViewModel.toggleTheme(val),
            ),
          ),

          SettingTile(
            title: "Profile Management",
            subtitle: "Edit your name, avatar and password.",
            icon: Icons.person_outline,
            trailing: IconButton(
              icon: Icon(
                Icons.chevron_right,
                color: isDark ? Colors.white70 : Colors.grey,
              ),
              onPressed: () {},
            ),
          ),

          SettingTile(
            title: "Security Settings",
            subtitle: "Two-factor authentication and login logs.",
            icon: Icons.security,
            trailing: IconButton(
              icon: Icon(
                Icons.chevron_right,
                color: isDark ? Colors.white70 : Colors.grey,
              ),
              onPressed: () {},
            ),
          ),
        ],
      ),
    );
  }
}
