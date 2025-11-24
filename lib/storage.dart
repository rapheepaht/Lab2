import 'dart:io';
import 'dart:convert';
import 'package:task_manager/task.dart';

/// Handles task persistence to the local filesystem as JSON.
class TaskStorage {
	final String filePath;

	TaskStorage(this.filePath);

	Future<bool> saveTasks(List<Task> tasks) async {
		try {
			final file = File(filePath);
			final jsonList = tasks.map((t) => t.toJson()).toList();
			final jsonString = JsonEncoder.withIndent('  ').convert(jsonList);
			await file.writeAsString(jsonString);
			print('Saved ${tasks.length} tasks to $filePath');
			return true;
		} catch (e) {
			print('Error saving tasks: $e');
			return false;
		}
	}

	Future<List<Task>> loadTasks() async {
		try {
			final file = File(filePath);
			if (!await file.exists()) {
				print('No saved tasks found');
				return [];
			}
			final jsonString = await file.readAsString();
			final jsonList = jsonDecode(jsonString) as List<dynamic>;
			final tasks = jsonList.map((e) => Task.fromJson(e as Map<String, dynamic>)).toList();
			print('Loaded ${tasks.length} tasks from $filePath');
			return tasks;
		} catch (e) {
			print('Error loading tasks: $e');
			return [];
		}
	}

	Future<bool> clearTasks() async {
		try {
			final file = File(filePath);
			if (await file.exists()) {
				await file.delete();
				print('Cleared all saved tasks');
				return true;
			}
			return false;
		} catch (e) {
			print('Error clearing tasks: $e');
			return false;
		}
	}

	Future<void> simulateNetworkDelay() async {
		print('Simulating network request...');
		await Future.delayed(const Duration(seconds: 1));
		print('Network request completed!');
	}
}