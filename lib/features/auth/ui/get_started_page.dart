import 'package:flutter/material.dart';
import '../../../core/assests/image.dart';
import '../../../core/constant.dart';
import '../../../core/widgets/app_button.dart';

class GetStartedScreen extends StatelessWidget {
  final VoidCallback onGetStarted;
  final VoidCallback onLogin;

  const GetStartedScreen({
    super.key,
    required this.onGetStarted,
    required this.onLogin,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          /// 🔹 Background Image
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage(Images.landing),
                fit: BoxFit.cover,
              ),
            ),
          ),

          /// 🔹 Dark Overlay
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withOpacity(0.3),
                  Colors.black.withOpacity(0.7),
                ],
              ),
            ),
          ),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  /// 🔹 App Logo / Name
                  // Column(
                  //   children: [
                  //     const SizedBox(height: 24),
                  //     Icon(
                  //       Icons.wb_sunny_outlined,
                  //       color: AppColors.primary,
                  //       size: 36,
                  //     ),
                  //     const SizedBox(height: 12),
                  //     Text(
                  //       "DAILY AURA",
                  //       style: TextStyle(
                  //         color: AppColors.text,
                  //         fontSize: 18,
                  //         fontWeight: FontWeight.w600,
                  //         letterSpacing: 2,
                  //       ),
                  //     ),
                  //   ],
                  // ),

                  /// 🔹 Quote Section
                  // Column(
                  //   children: [
                  //     Text(
                  //       "“The only way to do great work is to love what you do.”",
                  //       textAlign: TextAlign.center,
                  //       style: TextStyle(
                  //         color: AppColors.text,
                  //         fontSize: 26,
                  //         fontWeight: FontWeight.w300,
                  //         height: 1.4,
                  //         fontStyle: FontStyle.italic,
                  //       ),
                  //     ),
                  //     const SizedBox(height: 12),
                  //     Text(
                  //       "— Steve Jobs",
                  //       style: TextStyle(
                  //         color: AppColors.subText,
                  //         fontSize: 14,
                  //       ),
                  //     ),
                  //   ],
                  // ),

                  /// 🔹 Bottom Actions
                  Column(
                    children: [
                      AppButton(
                        text: "Get Started",
                        onTap: onGetStarted,
                      ),
                      const SizedBox(height: 16),
                      GestureDetector(
                        onTap: onLogin,
                        child: RichText(
                          text: TextSpan(
                            text: "Already have an account? ",
                            style: TextStyle(
                              color: AppColors.subText,
                            ),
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
                      const SizedBox(height: 16),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
