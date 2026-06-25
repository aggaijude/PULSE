import 'package:hive/hive.dart';

part 'reminder.g.dart';

@HiveType(typeId: 0)
class Reminder extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String title;

  @HiveField(2)
  int hour;

  @HiveField(3)
  int minute;

  @HiveField(4)
  bool isAm;

  @HiveField(5)
  String repeatType;

  @HiveField(6)
  String category;

  @HiveField(7)
  bool isActive;

  Reminder({
    required this.id,
    required this.title,
    required this.hour,
    required this.minute,
    required this.isAm,
    required this.repeatType,
    required this.category,
    this.isActive = true,
  });
}
