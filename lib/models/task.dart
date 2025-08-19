enum TaskPriority { low, medium, high }

class Task {
  final String id;
  final String title;
  final String startTime;
  final String endTime;
  final String dueDate;
  final TaskPriority priority;
  final String platform;
  final bool isCompleted;

  Task({
    required this.id,
    required this.title,
    required this.startTime,
    required this.endTime,
    required this.dueDate,
    required this.priority,
    required this.platform,
    required this.isCompleted,
  });
}
