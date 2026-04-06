import 'package:desktop_template/core/constants/app_colors.dart';
import 'package:desktop_template/features/navigation/logic/navigation_cubit.dart';
import 'package:desktop_template/features/navigation/logic/navigation_state.dart';
import 'package:desktop_template/core/services/toast_service.dart';
import 'package:desktop_template/features/settings/logic/settings_cubit.dart';
import 'package:desktop_template/features/settings/logic/settings_state.dart';
import 'package:desktop_template/features/settings/presentation/widgets/setting_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => SettingsCubit(),
      child: BlocBuilder<NavigationCubit, NavigationState>(
        builder: (context, navState) {
          final isDark = navState.isDarkMode;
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

                // 1. Email Notif (Uses SettingsCubit)
                BlocBuilder<SettingsCubit, SettingsState>(
                  builder: (context, settingsState) {
                    return SettingTile(
                      title: "Email Notifications",
                      subtitle: "Receive daily summary reports",
                      icon: Icons.mail_outline,
                      trailing: Switch(
                        value: settingsState.emailNotifications,
                        activeColor: activeColor,
                        onChanged: (value) {
                          context.read<SettingsCubit>().toggleEmail(value);
                        },
                      ),
                    );
                  },
                ),

                // 2. Dark Mode (Uses NavigationCubit)
                SettingTile(
                  title: "Dark Mode Theme",
                  subtitle: "Switch between Light and Dark interfaces",
                  icon: Icons.dark_mode_outlined,
                  trailing: Switch(
                    value: navState.isDarkMode,
                    activeColor: activeColor,
                    onChanged: (value) {
                      context.read<NavigationCubit>().toggleTheme(value);
                    },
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
        },
      ),
    );
  }
}
