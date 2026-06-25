import 'package:hive/hive.dart';

part 'completion_log.g.dart';

@HiveType(typeId: 1)
class CompletionLog extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String reminderId;

  @HiveField(2)
  DateTime timestamp;

  @HiveField(3)
  bool isCompleted;

  CompletionLog({
    required this.id,
    required this.reminderId,
    required this.timestamp,
    required this.isCompleted,
  });
}
