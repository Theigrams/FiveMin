import 'package:hive/hive.dart';

part 'task.g.dart';

@HiveType(typeId: 0)
class Task extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String title;

  @HiveField(2)
  TaskCategory category;

  @HiveField(3)
  DateTime createdAt;

  @HiveField(4)
  bool isCompleted;

  @HiveField(5)
  int totalMinutes; // 累计专注时长（分钟）

  @HiveField(6)
  int completedSessions; // 完成的专注次数

  Task({
    required this.id,
    required this.title,
    required this.category,
    required this.createdAt,
    this.isCompleted = false,
    this.totalMinutes = 0,
    this.completedSessions = 0,
  });
}

@HiveType(typeId: 1)
enum TaskCategory {
  @HiveField(0)
  paper, // 论文

  @HiveField(1)
  experiment, // 实验

  @HiveField(2)
  fitness, // 健身

  @HiveField(3)
  other, // 其他
}

extension TaskCategoryExtension on TaskCategory {
  String get displayName {
    switch (this) {
      case TaskCategory.paper:
        return '📝 论文';
      case TaskCategory.experiment:
        return '🔬 实验';
      case TaskCategory.fitness:
        return '💪 健身';
      case TaskCategory.other:
        return '📌 其他';
    }
  }

  String get emoji {
    switch (this) {
      case TaskCategory.paper:
        return '📝';
      case TaskCategory.experiment:
        return '🔬';
      case TaskCategory.fitness:
        return '💪';
      case TaskCategory.other:
        return '📌';
    }
  }
}
