import 'package:flutter/material.dart';
import 'package:taskati_app/core/constants/app_colors.dart';
import 'package:taskati_app/core/constants/app_images.dart';
import 'package:taskati_app/core/constants/app_strings.dart';
import 'package:taskati_app/core/styles/app_styles.dart';
import 'package:taskati_app/core/widgets/custom_button.dart';
import 'package:taskati_app/core/widgets/custom_icon.dart';
import 'package:taskati_app/core/widgets/custom_text_field.dart';
import 'package:taskati_app/features/tasks/task_model.dart';

class EditTaskScreen extends StatefulWidget {
  const EditTaskScreen({
    super.key,
    required this.isDarkMode,
    required this.task,
    required this.onUpdateTask,
  });

  final bool isDarkMode;
  final TaskModel task;
  final Function(TaskModel) onUpdateTask;

  @override
  State<EditTaskScreen> createState() => _EditTaskScreenState();
}

class _EditTaskScreenState extends State<EditTaskScreen> {
  late TextEditingController titleController;
  late TextEditingController descriptionController;
  late TextEditingController dateController;
  late TextEditingController timeController;

  @override
  void initState() {
    super.initState();
    titleController = TextEditingController(text: widget.task.title);
    descriptionController = TextEditingController(text: widget.task.description);
    dateController = TextEditingController(text: widget.task.date);
    timeController = TextEditingController(text: widget.task.time);
  }

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    dateController.dispose();
    timeController.dispose();
    super.dispose();
  }

  void updateTask() {
    if (titleController.text.trim().isEmpty) return;

    widget.onUpdateTask(
      TaskModel(
        title: titleController.text.trim(),
        description: descriptionController.text.trim(),
        date: dateController.text.trim(),
        time: timeController.text.trim(),
        isCompleted: widget.task.isCompleted,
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
          AppStrings.editTask,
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
                hintText: AppStrings.date,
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
                hintText: AppStrings.time,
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
                text: AppStrings.update,
                onPressed: updateTask,
              ),
            ],
          ),
        ),
      ),
    );
  }
}