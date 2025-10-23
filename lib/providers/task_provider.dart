import 'package:flutter/material.dart';
import '../models/task.dart';
import '../models/focus_session.dart';
import '../services/storage_service.dart';

class TaskProvider extends ChangeNotifier {
  List<Task> _tasks = [];
  Task? _currentTask;

  TaskProvider() {
    loadTasks();
  }

  List<Task> get tasks => _tasks;
  Task? get currentTask => _currentTask;

  List<Task> get activeTasks =>
      _tasks.where((task) => !task.isCompleted).toList();

  void loadTasks() {
    _tasks = StorageService.getAllTasks();
    // 按创建时间倒序排列
    _tasks.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    notifyListeners();
  }

  Future<void> addTask(String title, TaskCategory category) async {
    final task = Task(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      category: category,
      createdAt: DateTime.now(),
    );
    await StorageService.addTask(task);
    loadTasks();
  }

  Future<void> toggleTaskCompletion(Task task) async {
    task.isCompleted = !task.isCompleted;
    await StorageService.updateTask(task);
    loadTasks();
  }

  Future<void> deleteTask(Task task) async {
    await StorageService.deleteTask(task.id);
    loadTasks();
  }

  void setCurrentTask(Task? task) {
    _currentTask = task;
    notifyListeners();
  }

  Future<void> addFocusSession(
      String taskId, int minutes, bool isCompleted) async {
    final session = FocusSession(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      taskId: taskId,
      startTime: DateTime.now(),
      endTime: DateTime.now().add(Duration(minutes: minutes)),
      durationMinutes: minutes,
      isCompleted: isCompleted,
    );
    await StorageService.addSession(session);

    // 更新任务统计
    final task = StorageService.getTask(taskId);
    if (task != null) {
      task.totalMinutes += minutes;
      if (isCompleted) {
        task.completedSessions += 1;
      }
      await StorageService.updateTask(task);
      loadTasks();
    }
  }

  // 统计数据
  int get todayTotalMinutes => StorageService.getTotalMinutesToday();
  
  int get todayCompletedTasks => StorageService.getTotalCompletedTasksToday();

  int get totalActiveTasks => activeTasks.length;
}
