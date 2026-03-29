import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

class TasksProvider extends ChangeNotifier {
  final List<Map<String, dynamic>> _tasks = [];

  List<Map<String, dynamic>> get tasks => _tasks;

  final Box _box = Hive.box('tasksBox');

  TasksProvider() {
    _loadTasks();
  }

  void _loadTasks() {
    final storedTasks = _box.get('tasksList', defaultValue: []);
    _tasks.clear();

    for (var item in storedTasks) {
      _tasks.add(Map<String, dynamic>.from(item));
    }
    notifyListeners();
  }

  void _saveTasks() {
    _box.put('tasksList', _tasks);
  }

  void addTask(Map<String, dynamic> task) {
    _tasks.add(task);
    _saveTasks();
    notifyListeners();
  }

  void deleteTask(int index) {
    _tasks.removeAt(index);
    _saveTasks();
    notifyListeners();
  }

  void toggleTask(int index, bool isChecked) {
    _tasks[index] = {
      ..._tasks[index],
      'isChecked': isChecked,
    };
    _saveTasks();
    notifyListeners();
  }
}
