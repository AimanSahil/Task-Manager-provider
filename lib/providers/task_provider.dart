import 'package:flutter/foundation.dart';

import '../models/task.dart';

enum TaskFilter { all, pending, completed }

class TaskProvider extends ChangeNotifier {
  final List<Task> _tasks = [];
  TaskFilter _filter = TaskFilter.all;

  List<Task> get tasks => List.unmodifiable(_visibleTasks);

  TaskFilter get filter => _filter;

  int get totalTasks => _tasks.length;

  int get completedTasks =>
      _tasks.where((task) => task.isCompleted).length;

  int get pendingTasks => totalTasks - completedTasks;

  double get completionRate =>
      totalTasks == 0 ? 0 : completedTasks / totalTasks;

  List<Task> get _visibleTasks {
    switch (_filter) {
      case TaskFilter.pending:
        return _tasks.where((task) => !task.isCompleted).toList();
      case TaskFilter.completed:
        return _tasks.where((task) => task.isCompleted).toList();
      case TaskFilter.all:
        return List<Task>.from(_tasks);
    }
  }

  void addTask({
    required String title,
    required String description,
  }) {
    final trimmedTitle = title.trim();
    final trimmedDescription = description.trim();

    if (trimmedTitle.isEmpty) return;

    _tasks.insert(
      0,
      Task(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        title: trimmedTitle,
        description: trimmedDescription,
      ),
    );
    notifyListeners();
  }

  void toggleTask(String taskId) {
    final index = _tasks.indexWhere((task) => task.id == taskId);
    if (index == -1) return;

    final task = _tasks[index];
    _tasks[index] = task.copyWith(isCompleted: !task.isCompleted);
    notifyListeners();
  }

  void deleteTask(String taskId) {
    _tasks.removeWhere((task) => task.id == taskId);
    notifyListeners();
  }

  void setFilter(TaskFilter filter) {
    if (_filter == filter) return;
    _filter = filter;
    notifyListeners();
  }

  void seedDemoTasks() {
    if (_tasks.isNotEmpty) return;

    _tasks.addAll([
      Task(
        id: 'demo-1',
        title: 'Review project requirements',
        description: 'Check the Provider architecture and UI requirements.',
      ),
      Task(
        id: 'demo-2',
        title: 'Design task dashboard',
        description: 'Create a clean and responsive dashboard experience.',
        isCompleted: true,
      ),
      Task(
        id: 'demo-3',
        title: 'Test add and delete actions',
        description: 'Verify that task changes appear immediately in the UI.',
      ),
    ]);
    notifyListeners();
  }
}
