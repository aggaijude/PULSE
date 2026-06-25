import 'package:hive_flutter/hive_flutter.dart';
import '../models/reminder.dart';
import '../models/completion_log.dart';

class DatabaseService {
  static const String _remindersBoxName = 'reminders';
  static const String _logsBoxName = 'completion_logs';

  static Box<Reminder> get remindersBox => Hive.box<Reminder>(_remindersBoxName);
  static Box<CompletionLog> get logsBox => Hive.box<CompletionLog>(_logsBoxName);

  static Future<void> init() async {
    await Hive.initFlutter();
    Hive.registerAdapter(ReminderAdapter());
    Hive.registerAdapter(CompletionLogAdapter());
    
    await Hive.openBox<Reminder>(_remindersBoxName);
    await Hive.openBox<CompletionLog>(_logsBoxName);
  }

  static Future<void> addReminder(Reminder reminder) async {
    await remindersBox.put(reminder.id, reminder);
  }

  static Future<void> deleteReminder(String id) async {
    await remindersBox.delete(id);
    final keysToDelete = logsBox.values
        .where((log) => log.reminderId == id)
        .map((log) => log.key);
    await logsBox.deleteAll(keysToDelete);
  }

  static Future<void> toggleReminderActive(String id, bool isActive) async {
    final reminder = remindersBox.get(id);
    if (reminder != null) {
      reminder.isActive = isActive;
      await reminder.save();
    }
  }

  static Future<void> logCompletion(String reminderId, bool isCompleted) async {
    final log = CompletionLog(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      reminderId: reminderId,
      timestamp: DateTime.now(),
      isCompleted: isCompleted,
    );
    await logsBox.put(log.id, log);
  }

  static List<CompletionLog> getLogsForReminder(String reminderId) {
    return logsBox.values.where((log) => log.reminderId == reminderId).toList()
      ..sort((a, b) => b.timestamp.compareTo(a.timestamp));
  }
}
