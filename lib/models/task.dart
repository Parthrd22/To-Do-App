class Task {
  final int status, id;
  final String content;
  final String priority;
  final String taskDate;

  Task({
    required this.id,
    required this.status,
    required this.content,
    required this.priority,
    required this.taskDate,
  });
}