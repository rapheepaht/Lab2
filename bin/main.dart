import 'dart:io';
import 'package:task_manager/task.dart';
import 'package:task_manager/storage.dart';
import 'package:task_manager/src/core.dart';

late TaskManagerImpl manager;
late TaskStorage storage;

Future<void> main(List<String> arguments) async {
  manager = TaskManagerImpl();
  storage = TaskStorage('tasks.json');

  // Load tasks from disk
  final loaded = await storage.loadTasks();
  for (var t in loaded) {
    manager.addTask(t);
  }

  print('\n╔════════════════════════════════════════╗');
  print('║   Welcome to Task Manager CLI 📋    ║');
  print('╚════════════════════════════════════════╝\n');

  await showMenu();
}

Future<void> showMenu() async {
  bool running = true;

  while (running) {
    displayMenuOptions();
    final choice = getUserChoice();
    running = await handleMenuOption(choice);
  }
}

void displayMenuOptions() {
  print('\n┌────────────────────────────────────┐');
  print('│           Main Menu                │');
  print('├────────────────────────────────────┤');
  print('│ 1. Add Task                        │');
  print('│ 2. Edit Task                       │');
  print('│ 3. Search Task by Title            │');
  print('│ 4. Delete Task                     │');
  print('│ 5. Show All Tasks                  │');
  print('│ 6. Save Tasks                      │');
  print('│ 7. Load Tasks                      │');
  print('│ 8. Exit                            │');
  print('└────────────────────────────────────┘');
}

String getUserChoice() {
  stdout.write('\nChoose option (1-8): ');
  return stdin.readLineSync()?.trim() ?? '';
}

Future<bool> handleMenuOption(String choice) async {
  switch (choice) {
    case '1':
      await addTaskInteractive();
      return true;
    case '2':
      await editTaskInteractive();
      return true;
    case '3':
      await searchTaskInteractive();
      return true;
    case '4':
      await deleteTaskInteractive();
      return true;
    case '5':
      showAllTasks();
      return true;
    case '6':
      await saveTasks();
      return true;
    case '7':
      await loadTasks();
      return true;
    case '8':
      print('\n👋 Goodbye!');
      return false;
    default:
      print('❌ Invalid option. Please try again.');
      return true;
  }
}

Future<void> addTaskInteractive() async {
  print('\n─── Add New Task ───');
  stdout.write('Enter Task ID: ');
  final id = stdin.readLineSync()?.trim() ?? '';
  if (id.isEmpty) {
    print('❌ Task ID cannot be empty.');
    return;
  }

  stdout.write('Enter Task Title: ');
  final title = stdin.readLineSync()?.trim() ?? '';
  if (title.isEmpty) {
    print('❌ Title cannot be empty.');
    return;
  }

  stdout.write('Enter Task Description (optional): ');
  final description = stdin.readLineSync()?.trim() ?? '';

  stdout.write('📅 Enter Due Date (YYYY-MM-DD, optional): ');
  final dueDateStr = stdin.readLineSync()?.trim() ?? '';
  DateTime? dueDate;
  if (dueDateStr.isNotEmpty) {
    try {
      dueDate = DateTime.parse(dueDateStr);
      print('   ✅ Due date set: ${dueDate.toIso8601String().split('T').first}');
    } catch (e) {
      print('   ⚠️  Invalid date format (use YYYY-MM-DD). Skipping due date.');
    }
  }

  final task = Task(
    id: id,
    title: title,
    description: description,
    dueDate: dueDate,
  );

  if (manager.addTask(task)) {
    print('✅ Task added successfully!');
  } else {
    print('❌ Task with this ID already exists.');
  }
}

Future<void> editTaskInteractive() async {
  print('\n─── Edit Task ───');
  stdout.write('Enter Task ID to edit: ');
  final id = stdin.readLineSync()?.trim() ?? '';
  if (id.isEmpty) {
    print('❌ Task ID cannot be empty.');
    return;
  }

  final task = manager.findTaskById(id);
  if (task == null) {
    print('❌ Task not found.');
    return;
  }

  print('Current: $task');

  stdout.write('Enter new Title (press Enter to skip): ');
  final newTitle = stdin.readLineSync()?.trim();

  stdout.write('Enter new Description (press Enter to skip): ');
  final newDescription = stdin.readLineSync()?.trim();

  stdout.write('Mark as completed? (y/n, press Enter to skip): ');
  final completedStr = stdin.readLineSync()?.trim().toLowerCase();
  bool? isCompleted;
  if (completedStr == 'y') {
    isCompleted = true;
  } else if (completedStr == 'n') {
    isCompleted = false;
  }

  if (manager.updateTask(id,
      title: newTitle?.isNotEmpty == true ? newTitle : null,
      description: newDescription?.isNotEmpty == true ? newDescription : null,
      isCompleted: isCompleted)) {
    print('✅ Task updated successfully!');
    print('Updated: ${manager.findTaskById(id)}');
  } else {
    print('❌ Failed to update task.');
  }
}

Future<void> searchTaskInteractive() async {
  print('\n─── Search Task by Title ───');
  stdout.write('Enter search keyword: ');
  final query = stdin.readLineSync()?.trim() ?? '';
  if (query.isEmpty) {
    print('❌ Search keyword cannot be empty.');
    return;
  }

  final results = manager.findTasksByTitle(query);
  if (results.isEmpty) {
    print('❌ No tasks found matching "$query".');
  } else {
    print('\n🔍 Search Results:');
    for (var i = 0; i < results.length; i++) {
      print('  ${i + 1}. ${results[i]}');
    }
  }
}

Future<void> deleteTaskInteractive() async {
  print('\n─── Delete Task ───');
  stdout.write('Enter Task ID to delete: ');
  final id = stdin.readLineSync()?.trim() ?? '';
  if (id.isEmpty) {
    print('❌ Task ID cannot be empty.');
    return;
  }

  if (manager.removeTask(id)) {
    print('✅ Task deleted successfully!');
  } else {
    print('❌ Task not found.');
  }
}

void showAllTasks() {
  final tasks = manager.allTasks;
  if (tasks.isEmpty) {
    print('\n📭 No tasks.');
    return;
  }

  print('\n📋 All Tasks:');
  for (var i = 0; i < tasks.length; i++) {
    print('  ${i + 1}. ${tasks[i]}');
  }
}

Future<void> saveTasks() async {
  final success = await storage.saveTasks(manager.allTasks);
  if (success) {
    print('✅ Tasks saved to tasks.json');
  } else {
    print('❌ Failed to save tasks.');
  }
}

Future<void> loadTasks() async {
  print('Loading tasks...');
  manager = TaskManagerImpl();
  final loaded = await storage.loadTasks();
  for (var t in loaded) {
    manager.addTask(t);
  }
  print('✅ Tasks loaded. Total: ${manager.allTasks.length}');
}
