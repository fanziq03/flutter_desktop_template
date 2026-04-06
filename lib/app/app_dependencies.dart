import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:desktop_template/features/navigation/logic/navigation_cubit.dart';

/// Central place to register all global dependency providers.
/// Feature-local cubits (like DashboardCubit) are provided
/// inside their own feature pages, NOT here.
class AppDependencies extends StatelessWidget {
  final bool initialDarkMode;
  final Widget child;

  const AppDependencies({
    super.key,
    required this.initialDarkMode,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        // Global Navigation / App Shell state
        BlocProvider<NavigationCubit>(
          create: (_) => NavigationCubit(initialDark: initialDarkMode),
        ),

        // Add more GLOBAL cubits here as the app grows:
        // BlocProvider<AuthCubit>(...),
        // BlocProvider<UserSessionCubit>(...),
      ],
      child: child,
    );
  }
}
