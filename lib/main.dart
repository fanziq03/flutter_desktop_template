import 'package:flutter/material.dart';
import 'package:window_manager/window_manager.dart';
import 'package:desktop_template/app/app.dart';
import 'package:desktop_template/app/app_initialization.dart';
import 'package:desktop_template/app/app_dependencies.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 1. Initialize window settings
  await windowManager.ensureInitialized();
  WindowOptions windowOptions = const WindowOptions(
    size: Size(1280, 800),
    minimumSize: Size(900, 800),
    center: true,
    backgroundColor: Colors.transparent,
    skipTaskbar: false,
    titleBarStyle: TitleBarStyle.normal,
    title: 'Desktop Template',
  );
  windowManager.waitUntilReadyToShow(windowOptions, () async {
    await windowManager.show();
    await windowManager.focus();
    await windowManager.maximize();
  });

  // 2. Load app configuration (dark mode preference, etc.)
  final config = await AppInitialization.initialize();

  // 3. Run the app with dependencies
  runApp(
    AppDependencies(initialDarkMode: config.isDarkMode, child: const MyApp()),
  );
}
