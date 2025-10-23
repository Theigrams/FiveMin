import 'package:hive/hive.dart';

part 'focus_session.g.dart';

@HiveType(typeId: 2)
class FocusSession extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String taskId;

  @HiveField(2)
  DateTime startTime;

  @HiveField(3)
  DateTime? endTime;

  @HiveField(4)
  int durationMinutes; // 专注时长（分钟）

  @HiveField(5)
  bool isCompleted;

  FocusSession({
    required this.id,
    required this.taskId,
    required this.startTime,
    this.endTime,
    this.durationMinutes = 0,
    this.isCompleted = false,
  });

  // 计算实际时长
  int get actualDuration {
    if (endTime != null) {
      return endTime!.difference(startTime).inMinutes;
    }
    return durationMinutes;
  }
}
