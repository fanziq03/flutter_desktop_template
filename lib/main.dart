import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/theme.dart';
import 'viewmodels/main_viewmodel.dart';
import 'views/layout/main_layout.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. Setup Provider
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => MainViewModel())],
      // 2. Listen to MainViewModel to redraw MaterialApp when theme changes
      child: Consumer<MainViewModel>(
        builder: (context, viewModel, child) {
          return MaterialApp(
            title: 'Flutter Desktop Dashboard',
            debugShowCheckedModeBanner: false,
            // 3. Conditional Theme Logic
            theme: appTheme(),
            darkTheme: appDarkTheme(),
            themeMode: viewModel.isDarkMode ? ThemeMode.dark : ThemeMode.light,
            home: const MainLayout(),
          );
        },
      ),
    );
  }
}
