class Task {
  String id;
  String title;
  String description;
  DateTime? dueDate;
  bool isCompleted;

  Task({
    required this.id,
    required this.title,
    this.description = '',
    this.dueDate,
    this.isCompleted = false,
  });

  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String? ?? '',
      dueDate: json['dueDate'] != null ? DateTime.parse(json['dueDate'] as String) : null,
      isCompleted: json['isCompleted'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'dueDate': dueDate?.toIso8601String(),
      'isCompleted': isCompleted,
    };
  }

  bool isOverdue() {
    if (dueDate == null) return false;
    final now = DateTime.now();
    final dueEndOfDay = DateTime(dueDate!.year, dueDate!.month, dueDate!.day, 23, 59, 59);
    return !isCompleted && now.isAfter(dueEndOfDay);
  }

  @override
  String toString() {
    final due = dueDate != null ? dueDate!.toIso8601String().split('T').first : 'No due date';
    final status = isCompleted ? 'Completed' : 'Pending';
    return 'Task(id: $id, title: $title, due: $due, status: $status)';
  }
}
