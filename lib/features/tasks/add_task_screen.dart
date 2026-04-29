import 'package:flutter/material.dart';
import 'package:taskati_app/core/constants/app_colors.dart';
import 'package:taskati_app/core/constants/app_images.dart';
import 'package:taskati_app/core/constants/app_strings.dart';
import 'package:taskati_app/core/styles/app_styles.dart';
import 'package:taskati_app/core/widgets/custom_button.dart';
import 'package:taskati_app/core/widgets/custom_icon.dart';
import 'package:taskati_app/core/widgets/custom_text_field.dart';
import 'package:taskati_app/features/tasks/task_model.dart';

class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({
    super.key,
    required this.isDarkMode,
    required this.onAddTask,
  });

  final bool isDarkMode;
  final Function(TaskModel) onAddTask;

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();
  final dateController = TextEditingController();
  final timeController = TextEditingController();

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    dateController.dispose();
    timeController.dispose();
    super.dispose();
  }

  void submitTask() {
    if (titleController.text.trim().isEmpty) return;

    widget.onAddTask(
      TaskModel(
        title: titleController.text.trim(),
        description: descriptionController.text.trim(),
        date: dateController.text.trim().isEmpty
            ? 'No date'
            : dateController.text.trim(),
        time: timeController.text.trim().isEmpty
            ? 'No time'
            : timeController.text.trim(),
      ),
    );

    Navigator.pop(context);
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
          AppStrings.addTask,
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
              CustomTextField(
                controller: titleController,
                hintText: AppStrings.title,
              ),
              const SizedBox(height: 16),
              CustomTextField(
                controller: descriptionController,
                hintText: AppStrings.description,
                maxLines: 4,
              ),
              const SizedBox(height: 16),
              CustomTextField(
                controller: dateController,
                hintText: 'Date ex: 25 Apr 2026',
                prefixIcon: const CustomIcon(
                  assetName: AppImages.calendarIcon,
                  width: 20,
                  height: 20,
                  color: AppColors.primaryColor,
                ),
                suffixIcon: CustomIcon(
                  assetName: AppImages.arrowDownIcon,
                  width: 18,
                  height: 18,
                  color: isDark ? AppColors.white : AppColors.black,
                ),
              ),
              const SizedBox(height: 16),
              CustomTextField(
                controller: timeController,
                hintText: 'Time ex: 10:00 AM',
                prefixIcon: const Icon(
                  Icons.access_time,
                  color: AppColors.primaryColor,
                  size: 22,
                ),
                suffixIcon: CustomIcon(
                  assetName: AppImages.arrowDownIcon,
                  width: 18,
                  height: 18,
                  color: isDark ? AppColors.white : AppColors.black,
                ),
              ),
              const Spacer(),
              CustomButton(
                text: AppStrings.submit,
                onPressed: submitTask,
              ),
            ],
          ),
        ),
      ),
    );
  }
}