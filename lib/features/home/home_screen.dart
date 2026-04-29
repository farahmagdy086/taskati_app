import 'package:flutter/material.dart';
import 'package:taskati_app/core/constants/app_colors.dart';
import 'package:taskati_app/core/constants/app_images.dart';
import 'package:taskati_app/core/constants/app_strings.dart';
import 'package:taskati_app/core/styles/app_styles.dart';
import 'package:taskati_app/core/widgets/custom_icon.dart';
import 'package:taskati_app/features/profile/profile_screen.dart';
import 'package:taskati_app/features/tasks/add_task_screen.dart';
import 'package:taskati_app/features/tasks/edit_task_screen.dart';
import 'package:taskati_app/features/tasks/task_model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.isDarkMode,
    required this.toggleTheme,
  });

  final bool isDarkMode;
  final VoidCallback toggleTheme;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedFilterIndex = 0;

  final List<TaskModel> tasks = [
    TaskModel(
      title: 'Market Research',
      description: 'Grocery shopping app design Grocery shopping app design',
      date: '25 Apr 2026',
      time: '10:00 AM - 12:00 AM',
      isCompleted: true,
    ),
    TaskModel(
      title: 'Market Research',
      description: 'Grocery shopping app design Grocery shopping app design',
      date: '25 Apr 2026',
      time: '10:00 AM - 12:00 AM',
    ),
    TaskModel(
      title: 'Market Research Market ResearchMarket...',
      description: 'Grocery shopping app design Grocery shopping app design',
      date: '25 Apr 2026',
      time: '10:00 AM - 12:00 AM',
    ),
  ];

  void addTask(TaskModel task) {
    setState(() {
      tasks.add(task);
    });
  }

  void updateTask(int index, TaskModel task) {
    setState(() {
      tasks[index] = task;
    });
  }

  void deleteTask(int index) {
    setState(() {
      tasks.removeAt(index);
    });
  }

  List<TaskModel> get filteredTasks {
    if (selectedFilterIndex == 1) {
      return tasks.where((task) => !task.isCompleted).toList();
    } else if (selectedFilterIndex == 2) {
      return tasks.where((task) => task.isCompleted).toList();
    }
    return tasks;
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.white,
      floatingActionButton: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => AddTaskScreen(
                isDarkMode: isDark,
                onAddTask: addTask,
              ),
            ),
          );
        },
        child: SizedBox(
          width: 64,
          height: 64,
          child: CustomIcon(
            assetName: AppImages.addIcon,
            width: 64,
            height: 64,
          ),
        ),
      ),
      body: Container(
        color: isDark ? AppColors.darkBackground : AppColors.white,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
            child: Column(
              children: [
                _header(isDark),
                const SizedBox(height: 22),
                _topProgressCard(),
                const SizedBox(height: 24),
                _dateRow(isDark),
                const SizedBox(height: 24),
                _filterButtons(),
                const SizedBox(height: 20),
                Expanded(
                  child: filteredTasks.isEmpty
                      ? Center(
                          child: Text(
                            'No tasks yet',
                            style: AppStyles.s16(color: AppColors.grey),
                          ),
                        )
                      : ListView.separated(
                          itemCount: filteredTasks.length,
                          separatorBuilder: (context, index) =>
                              const SizedBox(height: 14),
                          itemBuilder: (context, index) {
                            final task = filteredTasks[index];
                            final realIndex = tasks.indexOf(task);
                            return _taskCard(realIndex, task, isDark);
                          },
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _header(bool isDark) {
    return Row(
      children: [
        const CircleAvatar(
          radius: 24,
          backgroundColor: AppColors.lightPurple,
          child: Icon(Icons.person, color: AppColors.white),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Hello!',
                style: AppStyles.s12(color: AppColors.grey),
              ),
              Text(
                AppStrings.userName,
                style: AppStyles.s18(
                  color: isDark ? AppColors.white : AppColors.black,
                  weight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
        IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => ProfileScreen(
                  isDarkMode: isDark,
                  toggleTheme: widget.toggleTheme,
                ),
              ),
            );
          },
          icon: Icon(
            Icons.person_outline,
            color: isDark ? AppColors.white : AppColors.black,
          ),
        ),
      ],
    );
  }

  Widget _topProgressCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.primaryColor,
            AppColors.lightPurple,
          ],
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Tue, 17 Feb',
                  style: AppStyles.s12(
                    color: AppColors.white,
                    weight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  "Your today's task almost\nalmost",
                  style: AppStyles.s16(
                    color: AppColors.white,
                    weight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            width: 68,
            height: 68,
            child: Stack(
              alignment: Alignment.center,
              children: [
                CircularProgressIndicator(
                  value: 0.85,
                  strokeWidth: 7,
                  backgroundColor: AppColors.white.withValues(alpha: 0.25),
                  valueColor: const AlwaysStoppedAnimation<Color>(
                    AppColors.white,
                  ),
                ),
                Text(
                  '85%',
                  style: AppStyles.s12(
                    color: AppColors.white,
                    weight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _dateRow(bool isDark) {
    final dates = [
      {'month': 'May', 'day': '23', 'name': 'Fri'},
      {'month': 'May', 'day': '24', 'name': 'Sat'},
      {'month': 'May', 'day': '25', 'name': 'Sun'},
      {'month': 'May', 'day': '26', 'name': 'Mon'},
      {'month': 'May', 'day': '27', 'name': 'Tue'},
    ];

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(dates.length, (index) {
        final selected = index == 2;

        return Container(
          width: 54,
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: selected ? AppColors.primaryColor : Colors.transparent,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            children: [
              Text(
                dates[index]['month']!,
                style: AppStyles.s12(
                  color: selected ? AppColors.white : AppColors.grey,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                dates[index]['day']!,
                style: AppStyles.s18(
                  color: selected
                      ? AppColors.white
                      : isDark
                          ? AppColors.white
                          : AppColors.black,
                  weight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                dates[index]['name']!,
                style: AppStyles.s12(
                  color: selected ? AppColors.white : AppColors.grey,
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _filterButtons() {
    return Row(
      children: [
        Expanded(child: _filterButton('All', 0)),
        const SizedBox(width: 10),
        Expanded(child: _filterButton('In Progress', 1)),
        const SizedBox(width: 10),
        Expanded(child: _filterButton('Completed', 2)),
      ],
    );
  }

  Widget _filterButton(String text, int index) {
    final selected = selectedFilterIndex == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedFilterIndex = index;
        });
      },
      child: Container(
        height: 38,
        decoration: BoxDecoration(
          color: selected
              ? AppColors.primaryColor
              : AppColors.lightPurple.withValues(alpha: 0.16),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Center(
          child: Text(
            text,
            style: AppStyles.s12(
              color: selected ? AppColors.white : AppColors.primaryColor,
              weight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }

  Widget _taskCard(int index, TaskModel task, bool isDark) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => EditTaskScreen(
              isDarkMode: isDark,
              task: task,
              onUpdateTask: (updatedTask) {
                updateTask(index, updatedTask);
              },
            ),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: isDark ? AppColors.black : AppColors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            if (!isDark)
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 16,
                offset: const Offset(0, 8),
              ),
          ],
        ),
        child: Row(
          children: [
            Checkbox(
              value: task.isCompleted,
              activeColor: AppColors.primaryColor,
              checkColor: AppColors.white,
              side: BorderSide(
                color: isDark ? AppColors.white : AppColors.grey,
                width: 1.4,
              ),
              onChanged: (value) {
                setState(() {
                  task.isCompleted = value ?? false;
                });
              },
            ),
            const SizedBox(width: 6),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    task.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppStyles.s16(
                      color: isDark ? AppColors.white : AppColors.black,
                      weight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    task.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppStyles.s12(color: AppColors.grey),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    task.time,
                    style: AppStyles.s12(
                      color: AppColors.primaryColor,
                      weight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            _statusBadge(task.isCompleted),
          ],
        ),
      ),
    );
  }

  Widget _statusBadge(bool isCompleted) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: isCompleted
            ? AppColors.lightPurple.withValues(alpha: 0.18)
            : AppColors.orange.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        isCompleted ? 'Done' : 'In Progress',
        style: AppStyles.s12(
          color: isCompleted ? AppColors.primaryColor : AppColors.orange,
          weight: FontWeight.w600,
        ),
      ),
    );
  }
}