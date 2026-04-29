import 'package:flutter/material.dart';
import 'package:taskati_app/core/constants/app_colors.dart';
import 'package:taskati_app/core/constants/app_strings.dart';
import 'package:taskati_app/core/styles/app_styles.dart';
import 'package:taskati_app/core/widgets/custom_button.dart';
import 'package:taskati_app/core/widgets/custom_text_field.dart';
import 'package:taskati_app/features/home/home_screen.dart';

class ProfileSetupScreen extends StatefulWidget {
  const ProfileSetupScreen({
    super.key,
    required this.isDarkMode,
    required this.toggleTheme,
  });

  final bool isDarkMode;
  final VoidCallback toggleTheme;

  @override
  State<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends State<ProfileSetupScreen> {
  final TextEditingController nameController = TextEditingController();

  @override
  void initState() {
    super.initState();
    nameController.text = AppStrings.userName;
  }

  @override
  void dispose() {
    nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.white,
      appBar: AppBar(
        backgroundColor: isDark ? AppColors.darkBackground : AppColors.white,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        title: Text(
          AppStrings.completeProfile,
          style: AppStyles.s20(
            color: isDark ? AppColors.white : AppColors.black,
            weight: FontWeight.w700,
          ),
        ),
        centerTitle: true,
      ),
      body: Container(
        color: isDark ? AppColors.darkBackground : AppColors.white,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(height: 20),

              CircleAvatar(
                radius: 55,
                backgroundColor: AppColors.lightPurple.withValues(alpha: 0.2),
                child: const Icon(
                  Icons.person,
                  size: 50,
                  color: AppColors.primaryColor,
                ),
              ),

              const SizedBox(height: 16),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _smallButton('From Camera'),
                  const SizedBox(width: 10),
                  _smallButton('From Gallery'),
                ],
              ),

              const SizedBox(height: 30),

              CustomTextField(
                controller: nameController,
                hintText: AppStrings.enterName,
              ),

              const Spacer(),

              CustomButton(
                text: AppStrings.save,
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => HomeScreen(
                        isDarkMode: isDark,
                        toggleTheme: widget.toggleTheme,
                      ),
                    ),
                  );
                },
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _smallButton(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.lightPurple.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: AppStyles.s12(
          color: AppColors.primaryColor,
          weight: FontWeight.w600,
        ),
      ),
    );
  }
}