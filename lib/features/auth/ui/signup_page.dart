import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constant.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_input.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';

class SignupScreen extends StatelessWidget {
  SignupScreen({required this.onLogin});
  final VoidCallback onLogin;

  final name = TextEditingController();
  final email = TextEditingController();
  final password = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: Stack(
        children: [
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

                  Text(
                    "Create Account",
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: AppColors.text,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "Join our community of seekers and dreamers.",
                    style: TextStyle(
                      color: AppColors.subText,
                      fontSize: 16,
                    ),
                  ),

                  const SizedBox(height: 40),

                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: AppColors.card.withOpacity(0.9),
                      borderRadius: BorderRadius.circular(24),
                      border:
                      Border.all(color: Colors.white.withOpacity(0.05)),
                    ),
                    child: BlocBuilder<AuthBloc, AuthenticationState>(
                      builder: (context, state) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            _label("Full Name"),
                            AppInput(
                              hint: "Enter your name",
                              controller: name,
                            ),
                            const SizedBox(height: 16),

                            _label("Email Address"),
                            AppInput(
                              hint: "name@example.com",
                              controller: email,
                            ),
                            const SizedBox(height: 16),

                            _label("Password"),
                            AppInput(
                              hint: "Create a password",
                              controller: password,
                              obscure: true,
                            ),

                            const SizedBox(height: 24),

                            AppButton(
                              text: "Sign Up",
                              loading: state.isLoading,
                              onTap: () {
                                context.read<AuthBloc>().add(
                                  SignUpRequested(
                                    name.text,
                                    email.text,
                                    password.text,
                                  ),
                                );
                              },
                            ),
                          ],
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 24),

                  Center(
                    child: GestureDetector(
                      onTap: onLogin,
                      child: RichText(
                        text: TextSpan(
                          text: "Already have an account? ",
                          style:
                          TextStyle(color: AppColors.subText),
                          children: [
                            TextSpan(
                              text: "Log In",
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

