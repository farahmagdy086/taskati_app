import 'package:flutter/material.dart';
import 'package:taskati_app/core/constants/app_colors.dart';
import 'package:taskati_app/core/constants/app_images.dart';
import 'package:taskati_app/core/constants/app_strings.dart';
import 'package:taskati_app/core/styles/app_styles.dart';
import 'package:taskati_app/core/widgets/custom_icon.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({
    super.key,
    required this.isDarkMode,
    required this.toggleTheme,
  });

  final bool isDarkMode;
  final VoidCallback toggleTheme;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.white,
      appBar: AppBar(
        backgroundColor: isDark ? AppColors.darkBackground : AppColors.white,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: CustomIcon(
            assetName: AppImages.arrowLeftIcon,
            width: 22,
            height: 22,
            color: isDark ? AppColors.white : AppColors.black,
          ),
        ),
        title: Text(
          'Profile',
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
              const CircleAvatar(
                radius: 55,
                backgroundColor: AppColors.lightPurple,
                child: Icon(
                  Icons.person,
                  size: 55,
                  color: AppColors.white,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                AppStrings.userName,
                style: AppStyles.s24(
                  color: isDark ? AppColors.white : AppColors.black,
                  weight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                AppStrings.userEmail,
                style: AppStyles.s14(color: AppColors.grey),
              ),
              const SizedBox(height: 34),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
                decoration: BoxDecoration(
                  color: isDark ? AppColors.black : AppColors.fieldColor,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.dark_mode_outlined,
                      color: isDark ? AppColors.white : AppColors.black,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        AppStrings.darkMode,
                        style: AppStyles.s16(
                          color: isDark ? AppColors.white : AppColors.black,
                          weight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Switch(
                      value: isDark,
                      activeColor: AppColors.primaryColor,
                      onChanged: (_) => toggleTheme(),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}