import 'dart:convert';
import 'dart:io';

import 'package:task_manager/task.dart';

class TaskManager {
  final List<Task> _tasks = [];

  void addTask(Task task) {
    _tasks.add(task);
    print('Added: ${task.title}');
  }

  bool editTask(String title, {String? newTitle, String? newDescription, bool? done}) {
    for (var task in _tasks) {
      if (task.title == title) {
        if (newTitle != null) task.title = newTitle;
        if (newDescription != null) task.description = newDescription;
        if (done != null) task.isCompleted = done;
        print('Edited: ${task.title}');
        return true;
      }
    }
    print('Task not found with title: $title');
    return false;
  }

  Task? findTaskByTitle(String title) {
    for (var task in _tasks) {
      if (task.title == title) {
        print('Found: ${task.title}');
        return task;
      }
    }
    print('Task not found.');
    return null;
  }

  bool deleteTask(String title) {
    for (int i = 0; i < _tasks.length; i++) {
      if (_tasks[i].title == title) {
        _tasks.removeAt(i);
        print('Deleted: $title');
        return true;
      }
    }
    print('Task not found.');
    return false;
  }

  Future<void> saveToFile(String filePath) async {
    final file = File(filePath);
    final jsonList = _tasks.map((t) => t.toJson()).toList();
    await file.writeAsString(jsonEncode(jsonList));
    print('Saved ${_tasks.length} tasks.');
  }

  Future<void> loadFromFile(String filePath) async {
    final file = File(filePath);

    if (!await file.exists()) {
      print('File not found.');
      return;
    }

    final List<dynamic> jsonList = jsonDecode(await file.readAsString());
    _tasks.clear();
    _tasks.addAll(jsonList.map((e) => Task.fromJson(e as Map<String, dynamic>)));
    print('Loaded ${_tasks.length} tasks.');
  }

  void showAllTasks() {
    if (_tasks.isEmpty) {
      print('No tasks.');
      return;
    }
    print('All tasks:');
    for (var task in _tasks) {
      print(task);
    }
  }
}

// Helper used by tests
int calculate() => 42;
