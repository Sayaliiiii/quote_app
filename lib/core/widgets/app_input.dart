import 'package:flutter/material.dart';

import '../constant.dart';

class AppInput extends StatelessWidget {
  final String hint;
  final bool obscure;
  final TextEditingController controller;

  const AppInput({
    required this.hint,
    required this.controller,
    this.obscure = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      style: const TextStyle(
        color: Colors.white,   // text color
        fontSize: 16,
      ),
      cursorColor: AppColors.primary,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(
          color: AppColors.subText.withOpacity(0.7),
        ),
        filled: true,
        fillColor: AppColors.surface,   // DARK background instead of white
        contentPadding: const EdgeInsets.all(18),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(
            color: Colors.white.withOpacity(0.08),
          ),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(
            color: AppColors.primary,
            width: 1.5,
          ),
        ),
      ),
    );

  }
}
