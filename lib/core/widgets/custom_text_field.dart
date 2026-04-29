import 'package:flutter/material.dart';
import 'package:taskati_app/core/constants/app_colors.dart';
import 'package:taskati_app/core/styles/app_styles.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,
    required this.hintText,
    this.controller,
    this.maxLines = 1,
    this.keyboardType,
    this.prefixIcon,
    this.suffixIcon,
  });

  final String hintText;
  final TextEditingController? controller;
  final int maxLines;
  final TextInputType? keyboardType;
  final Widget? prefixIcon;
  final Widget? suffixIcon;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return TextField(
      controller: controller,
      maxLines: maxLines,
      keyboardType: keyboardType,
      style: AppStyles.s14(
        color: isDark ? AppColors.white : AppColors.black,
      ),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: AppStyles.s14(color: AppColors.grey),
        prefixIcon: prefixIcon == null
            ? null
            : Padding(
                padding: const EdgeInsets.all(14),
                child: prefixIcon,
              ),
        suffixIcon: suffixIcon == null
            ? null
            : Padding(
                padding: const EdgeInsets.all(14),
                child: suffixIcon,
              ),
        filled: true,
        fillColor: isDark ? AppColors.black : AppColors.fieldColor,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(
            color: AppColors.primaryColor,
            width: 1.2,
          ),
        ),
      ),
    );
  }
}