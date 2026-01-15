import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constant.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_input.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';

class LoginScreen extends StatelessWidget {
  final VoidCallback onSignup;
  LoginScreen({required this.onSignup});

  final email = TextEditingController();
  final password = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: Stack(
        children: [
          // Background Gradient
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFF0B0E14),
                  Color(0xFF141A2A),
                ],
              ),
            ),
          ),

          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 40),

                  /// 🔹 Header
                  Text(
                    "Log In",
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: AppColors.text,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "Feed your soul with daily inspiration.",
                    style: TextStyle(
                      color: AppColors.subText,
                      fontSize: 16,
                    ),
                  ),

                  const SizedBox(height: 40),

                  /// 🔹 Glass Card
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: AppColors.card.withOpacity(0.9),
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: Colors.white.withOpacity(0.05)),
                    ),
                    child: BlocConsumer<AuthBloc, AuthenticationState>(
                      listener: (context, state) {
                        if (state.error != null) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(state.error!)),
                          );
                        }
                      },
                      builder: (context, state) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            /// Email
                            _label("Email Address"),
                            AppInput(
                              hint: "Enter your email",
                              controller: email,
                            ),
                            const SizedBox(height: 16),

                            /// Password
                            _label("Password"),
                            AppInput(
                              hint: "Enter your password",
                              controller: password,
                              obscure: true,
                            ),

                            Align(
                              alignment: Alignment.centerRight,
                              child: TextButton(
                                onPressed: () {
                                  context.read<AuthBloc>().add(
                                      ResetPasswordRequested(email.text));
                                },
                                child: Text(
                                  "Forgot Password?",
                                  style:
                                  TextStyle(color: AppColors.primary),
                                ),
                              ),
                            ),

                            const SizedBox(height: 12),

                            /// Login Button
                            AppButton(
                              text: "Log In",
                              loading: state.isLoading,
                              onTap: () {
                                context.read<AuthBloc>().add(
                                  LoginRequested(
                                      email.text, password.text),
                                );
                              },
                            ),
                          ],
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 24),

                  /// Bottom Navigation
                  Center(
                    child: GestureDetector(
                      onTap: onSignup,
                      child: RichText(
                        text: TextSpan(
                          text: "Don't have an account? ",
                          style:
                          TextStyle(color: AppColors.subText),
                          children: [
                            TextSpan(
                              text: "Sign Up",
                              style: TextStyle(
                                color: AppColors.primary,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _label(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        text,
        style: TextStyle(
          color: AppColors.subText,
          fontSize: 14,
        ),
      ),
    );
  }
}

