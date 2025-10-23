import 'package:hive_flutter/hive_flutter.dart';
import '../models/task.dart';
import '../models/focus_session.dart';

class StorageService {
  static const String tasksBoxName = 'tasks';
  static const String sessionsBoxName = 'sessions';

  static Future<void> init() async {
    await Hive.initFlutter();

    // 注册适配器
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(TaskAdapter());
    }
    if (!Hive.isAdapterRegistered(1)) {
      Hive.registerAdapter(TaskCategoryAdapter());
    }
    if (!Hive.isAdapterRegistered(2)) {
      Hive.registerAdapter(FocusSessionAdapter());
    }

    // 打开盒子
    await Hive.openBox<Task>(tasksBoxName);
    await Hive.openBox<FocusSession>(sessionsBoxName);
  }

  // 任务相关
  static Box<Task> get tasksBox => Hive.box<Task>(tasksBoxName);

  static Future<void> addTask(Task task) async {
    await tasksBox.put(task.id, task);
  }

  static Future<void> updateTask(Task task) async {
    await task.save();
  }

  static Future<void> deleteTask(String taskId) async {
    await tasksBox.delete(taskId);
  }

  static List<Task> getAllTasks() {
    return tasksBox.values.toList();
  }

  static Task? getTask(String taskId) {
    return tasksBox.get(taskId);
  }

  // 专注记录相关
  static Box<FocusSession> get sessionsBox =>
      Hive.box<FocusSession>(sessionsBoxName);

  static Future<void> addSession(FocusSession session) async {
    await sessionsBox.put(session.id, session);
  }

  static Future<void> updateSession(FocusSession session) async {
    await session.save();
  }

  static List<FocusSession> getTaskSessions(String taskId) {
    return sessionsBox.values.where((s) => s.taskId == taskId).toList();
  }

  static List<FocusSession> getTodaySessions() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    return sessionsBox.values
        .where((s) => s.startTime.isAfter(today))
        .toList();
  }

  // 统计数据
  static int getTotalMinutesToday() {
    return getTodaySessions()
        .where((s) => s.isCompleted)
        .fold(0, (sum, s) => sum + s.durationMinutes);
  }

  static int getTotalCompletedTasksToday() {
    final today = DateTime.now();
    final todayStart = DateTime(today.year, today.month, today.day);
    return tasksBox.values
        .where((task) =>
            task.isCompleted &&
            task.createdAt.isAfter(todayStart))
        .length;
  }
}
