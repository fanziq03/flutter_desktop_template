import 'package:desktop_template/core/app_initialization.dart';
import 'package:desktop_template/core/app_providers.dart';
import 'package:desktop_template/core/theme.dart';
import 'package:desktop_template/views/layout/viewmodels/main_viewmodel.dart';
import 'package:desktop_template/views/layout/widgets/main_layout.dart';
import 'package:desktop_template/views/pages/auth/login_page.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:toastification/toastification.dart';
import 'package:window_manager/window_manager.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Window Manager
  await windowManager.ensureInitialized();
  WindowOptions windowOptions = const WindowOptions(
    size: Size(1280, 800),
    minimumSize: Size(900, 800),
    center: true,
    title: 'Admin Desktop App',
  );
  windowManager.waitUntilReadyToShow(windowOptions, () async {
    await windowManager.maximize(); // Full screen on start
    await windowManager.show();
    await windowManager.focus();
  });

  // Load Settings
  final prefs = await SharedPreferences.getInstance();
  final bool isDark = prefs.getBool('isDarkMode') ?? false;

  final appConfig = AppInitialization(
    isDarkMode: isDark,
  );

  runApp(MyApp(config: appConfig));
}

class MyApp extends StatelessWidget {
  final AppInitialization config;
  
  const MyApp({super.key, required this.config});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: AppProviders.getProviders(config),
      
      child: Consumer<MainViewModel>(
        builder: (context, viewModel, child) {
          return ToastificationWrapper(
            child: MaterialApp(
              debugShowCheckedModeBanner: false,
              theme: appTheme(),
              darkTheme: appDarkTheme(),
              themeMode: viewModel.isDarkMode ? ThemeMode.dark : ThemeMode.light,
              home: viewModel.isLoggedIn ? const MainLayout() : const LoginPage(),
            ),
          );
        },
      ),
    );
  }
}