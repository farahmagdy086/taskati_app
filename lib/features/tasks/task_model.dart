class TaskModel {
  String title;
  String description;
  String date;
  String time;
  bool isCompleted;

  TaskModel({
    required this.title,
    required this.description,
    required this.date,
    required this.time,
    this.isCompleted = false,
  });
}