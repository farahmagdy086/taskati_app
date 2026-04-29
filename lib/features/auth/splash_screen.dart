import 'dart:async';
import 'package:flutter/material.dart';
import 'package:taskati_app/core/constants/app_colors.dart';
import 'package:taskati_app/core/constants/app_images.dart';
import 'package:taskati_app/core/styles/app_styles.dart';
import 'package:taskati_app/features/auth/profile_setup_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({
    super.key,
    required this.isDarkMode,
    required this.toggleTheme,
  });

  final bool isDarkMode;
  final VoidCallback toggleTheme;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Timer(const Duration(seconds: 2), () {
      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => ProfileSetupScreen(
            isDarkMode: widget.isDarkMode,
            toggleTheme: widget.toggleTheme,
          ),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final Color backgroundColor =
        widget.isDarkMode ? AppColors.darkBackground : AppColors.white;

    final Color textColor =
        widget.isDarkMode ? AppColors.white : AppColors.black;

    return Scaffold(
      backgroundColor: backgroundColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              AppImages.logo,
              width: 130,
              height: 130,
              fit: BoxFit.contain,
            ),
            const SizedBox(height: 22),
            Text(
              'Taskati',
              style: AppStyles.s26(
                color: textColor,
                weight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "It's time to get organized",
              style: AppStyles.s14(color: AppColors.grey),
            ),
          ],
        ),
      ),
    );
  }
}