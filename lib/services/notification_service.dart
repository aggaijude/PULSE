import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;
import 'package:permission_handler/permission_handler.dart';
import '../models/reminder.dart';
import 'package:flutter/material.dart';

class NotificationService {
  static final FlutterLocalNotificationsPlugin _notificationsPlugin =
      FlutterLocalNotificationsPlugin();

  static GlobalKey<NavigatorState>? navigatorKey;

  static Future<void> init(GlobalKey<NavigatorState> navKey) async {
    navigatorKey = navKey;
    tz.initializeTimeZones();
    
    const AndroidInitializationSettings androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');
        
    const InitializationSettings initSettings = InitializationSettings(
      android: androidSettings,
    );
    
    await _notificationsPlugin.initialize(
      settings: initSettings,
      onDidReceiveNotificationResponse: _onSelectNotification,
    );
  }

  static void _onSelectNotification(NotificationResponse response) {
    if (response.payload != null && navigatorKey != null) {
      // In a real app we would parse the payload and fetch the reminder
      // Here we will just push the ActiveAlarmScreen route via named route
      navigatorKey!.currentState?.pushNamed('/active_alarm', arguments: response.payload);
    }
  }

  static Future<void> requestPermissions() async {
    await Permission.notification.request();
    await Permission.scheduleExactAlarm.request();
    await _notificationsPlugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.requestExactAlarmsPermission();
  }

  static Future<void> scheduleAlarm(Reminder reminder) async {
    if (!reminder.isActive) return;

    final now = tz.TZDateTime.now(tz.local);
    int hour = reminder.isAm ? (reminder.hour == 12 ? 0 : reminder.hour) : (reminder.hour == 12 ? 12 : reminder.hour + 12);
    
    tz.TZDateTime scheduledDate = tz.TZDateTime(
      tz.local, now.year, now.month, now.day, hour, reminder.minute,
    );

    if (scheduledDate.isBefore(now)) {
      scheduledDate = scheduledDate.add(const Duration(days: 1));
    }

    const androidDetails = AndroidNotificationDetails(
      'pulse_alarms',
      'Pulse Alarms',
      channelDescription: 'Alarm notifications that wake up the device',
      importance: Importance.max,
      priority: Priority.high,
      fullScreenIntent: true,
      category: AndroidNotificationCategory.alarm,
    );

    const notificationDetails = NotificationDetails(android: androidDetails);

    await _notificationsPlugin.zonedSchedule(
      id: reminder.id.hashCode,
      title: 'Pulse Alarm',
      body: reminder.title,
      scheduledDate: scheduledDate,
      notificationDetails: notificationDetails,
      androidScheduleMode: AndroidScheduleMode.alarmClock,
      payload: reminder.id,
      matchDateTimeComponents: reminder.repeatType == 'Daily' ? DateTimeComponents.time : null,
    );
  }

  static Future<void> cancelAlarm(String id) async {
    await _notificationsPlugin.cancel(id: id.hashCode);
  }

  static Future<void> snoozeAlarm(Reminder reminder) async {
    final snoozeDate = tz.TZDateTime.now(tz.local).add(const Duration(minutes: 10));
    
    const androidDetails = AndroidNotificationDetails(
      'pulse_alarms_snooze',
      'Pulse Snooze Alarms',
      importance: Importance.max,
      priority: Priority.high,
      fullScreenIntent: true,
      category: AndroidNotificationCategory.alarm,
    );

    await _notificationsPlugin.zonedSchedule(
      id: reminder.id.hashCode + 1, 
      title: 'Pulse Alarm (Snoozed)',
      body: reminder.title,
      scheduledDate: snoozeDate,
      notificationDetails: const NotificationDetails(android: androidDetails),
      androidScheduleMode: AndroidScheduleMode.alarmClock,
      payload: reminder.id,
    );
  }
}
