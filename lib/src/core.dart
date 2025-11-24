import 'package:task_manager/task.dart';

/// Task manager implementation used by the CLI
class TaskManagerImpl {
  final List<Task> _tasks = [];
  final Map<String, Task> _taskMap = {};
  final Set<String> _taskIds = {};

  List<Task> get allTasks => List.unmodifiable(_tasks);

  bool addTask(Task task) {
    if (_taskIds.contains(task.id)) return false;
    _tasks.add(task);
    _taskMap[task.id] = task;
    _taskIds.add(task.id);
    return true;
  }

  bool updateTask(String id, {String? title, String? description, DateTime? dueDate, bool? isCompleted}) {
    final task = _taskMap[id];
    if (task == null) return false;
    if (title != null) task.title = title;
    if (description != null) task.description = description;
    if (dueDate != null) task.dueDate = dueDate;
    if (isCompleted != null) task.isCompleted = isCompleted;
    return true;
  }

  List<Task> findTasksByTitle(String query) {
    final q = query.toLowerCase();
    return _tasks.where((t) => t.title.toLowerCase().contains(q)).toList();
  }

  Task? findTaskById(String id) => _taskMap[id];

  bool removeTask(String id) {
    final task = _taskMap[id];
    if (task == null) return false;
    _tasks.remove(task);
    _taskMap.remove(id);
    _taskIds.remove(id);
    return true;
  }

  Map<String, int> getTaskStats() {
    return {
      'total': _tasks.length,
      'pending': _tasks.where((t) => !t.isCompleted).length,
      'completed': _tasks.where((t) => t.isCompleted).length,
      'overdue': _tasks.where((t) => t.isOverdue()).length,
    };
  }
}
