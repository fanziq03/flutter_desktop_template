import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:desktop_template/shared/theme/app_theme.dart';
import 'package:desktop_template/features/navigation/logic/navigation_cubit.dart';
import 'package:desktop_template/features/navigation/logic/navigation_state.dart';
import 'package:desktop_template/features/navigation/presentation/pages/main_layout.dart';
import 'package:desktop_template/features/auth/presentation/pages/login_page.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NavigationCubit, NavigationState>(
      builder: (context, state) {
        return MaterialApp(
          title: 'Desktop Template',
          debugShowCheckedModeBanner: false,
          theme: appTheme(),
          darkTheme: appDarkTheme(),
          themeMode: state.isDarkMode ? ThemeMode.dark : ThemeMode.light,
          home: state.isLoggedIn ? const MainLayout() : const LoginPage(),
        );
      },
    );
  }
}
