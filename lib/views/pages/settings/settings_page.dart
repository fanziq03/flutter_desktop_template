import 'package:desktop_template/core/constants.dart';
import 'package:desktop_template/core/utils/toast_service.dart';
import 'package:desktop_template/views/layout/viewmodels/main_viewmodel.dart';
import 'package:desktop_template/views/pages/settings/viewmodel/settings_viewmodel.dart';
import 'package:desktop_template/views/pages/settings/widgets/setting_tile.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  final SettingsViewModel _settingsViewModel = SettingsViewModel();

  @override
  void initState() {
    super.initState();
    // Load saved switch state when page is born
    _settingsViewModel.loadSettings();
  }

  @override
  void dispose() {
    _settingsViewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final mainVm = Provider.of<MainViewModel>(context);
    final isDark = mainVm.isDarkMode;
    final Color activeColor = isDark ? AppColors.primaryLight : AppColors.primary;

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
              color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimary
            )
          ),
          const SizedBox(height: 24),

          // 1. Email Notif (Uses Local + SharedPrefs)
          ValueListenableBuilder<bool>(
            valueListenable: _settingsViewModel.emailNotifications,
            builder: (context, val, _) {
              return SettingTile(
                title: "Email Notifications",
                subtitle: "Receive daily summary reports",
                icon: Icons.mail_outline,
                trailing: Switch(
                  value: val,
                  activeColor: activeColor,
                  onChanged: _settingsViewModel.toggleEmail,
                ),
              );
            },
          ),

          // 2. Dark Mode (Uses Global Provider)
          SettingTile(
            title: "Dark Mode Theme",
            subtitle: "Switch between Light and Dark interfaces",
            icon: Icons.dark_mode_outlined,
            trailing: Switch(
              value: mainVm.isDarkMode,
              activeColor: activeColor,
              onChanged: (value) => mainVm.toggleTheme(value, context),
            ),
          ),
          
          // 3. Profile
          SettingTile(
            title: "Profile Management",
            subtitle: "Edit your name, avatar and password.",
            icon: Icons.person_outline,
            trailing: IconButton(
              icon: Icon(Icons.chevron_right, color: isDark ? Colors.white70 : Colors.grey),
              onPressed: () {},
            ),
          ),

          // 4. Security
          SettingTile(
            title: "Security Settings",
            subtitle: "Manage password and 2FA",
            icon: Icons.security,
            trailing: IconButton(
              icon: Icon(Icons.chevron_right, color: isDark ? Colors.white70 : Colors.grey),
              onPressed: () {},
            ),
          ),

          const SizedBox(height: 30),
          Text("System Testing", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: isDark ? Colors.white : Colors.black87)),
          const SizedBox(height: 15),

          // Test Toast Buttons
          Row(
            children: [
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  ToastService.showInfo(
                    context: context,
                    title: "Information",
                    description: "This is a standard system message.",
                  );
                },
                child: const Text("Test Info Toast"),
              ),
              const SizedBox(width: 15),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.success,
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  ToastService.showSuccess(
                    context: context,
                    title: "Operation Successful",
                    description: "The data has been saved securely.",
                  );
                },
                child: const Text("Test Success Toast"),
              ),
              const SizedBox(width: 15),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.danger,
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  ToastService.showError(
                    context: context,
                    title: "Critical Error",
                    description: "Unable to connect to the database.",
                  );
                },
                child: const Text("Test Error Toast"),
              ),
            ],
          )
        ],
      ),
    );
  }
}