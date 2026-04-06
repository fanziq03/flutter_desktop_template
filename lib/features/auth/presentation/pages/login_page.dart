import 'package:desktop_template/shared/widgets/app_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:desktop_template/core/constants/app_colors.dart';
import 'package:desktop_template/features/navigation/logic/navigation_cubit.dart';
import 'package:desktop_template/features/navigation/logic/navigation_state.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isLoading = false;

  void _handleLogin() async {
    setState(() => _isLoading = true);
    
    await Future.delayed(const Duration(milliseconds: 1500));
    
    if (!mounted) return;
    context.read<NavigationCubit>().login(
      _emailController.text, 
      _passwordController.text
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NavigationCubit, NavigationState>(
      builder: (context, state) {
        final isDark = state.isDarkMode;

        final bgColor = isDark ? AppColors.backgroundDark : AppColors.background;
        final cardColor = isDark ? AppColors.surfaceDark : Colors.white;
        final textColor = isDark ? Colors.white : AppColors.textPrimary;

        return Scaffold(
          backgroundColor: bgColor,
          body: Center(
            child: Container(
              width: 450,
              padding: const EdgeInsets.all(40),
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(isDark ? 0.5 : 0.1),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  )
                ],
                border: Border.all(color: isDark ? AppColors.borderDark : Colors.white)
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.spa, size: 40, color: AppColors.primary),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Center(
                    child: Text(
                      "Welcome Back", 
                      style: TextStyle(
                        fontSize: 24, 
                        fontWeight: FontWeight.bold,
                        color: textColor
                      )
                    ),
                  ),
                  const SizedBox(height: 10),
                  Center(
                    child: Text(
                      "Enter your credentials to access the workspace.",
                      style: TextStyle(color: isDark ? Colors.white54 : Colors.grey),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: 30),

                  AppTextField(
                    label: "Email Address",
                    hintText: "admin@company.com",
                    controller: _emailController,
                  ),
                  
                  const SizedBox(height: 20),

                  AppTextField(
                    label: "Password",
                    hintText: "••••••••",
                    controller: _passwordController,
                    isPassword: true, 
                  ),

                  const SizedBox(height: 30),

                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: _isLoading ? null : _handleLogin,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        elevation: 2,
                      ),
                      child: _isLoading 
                        ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                        : const Text("Sign In", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    ),
                  ),
                  
                  const SizedBox(height: 20),
                  Center(
                    child: TextButton(
                      onPressed: () {},
                      child: Text("Forgot Password?", style: TextStyle(color: isDark ? Colors.white54 : AppColors.textSecondary)),
                    ),
                  )
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
