// lib/providers/reminder_provider.dart

import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import '../models/reminder.dart';

class ReminderProvider with ChangeNotifier {
  final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin =
  FlutterLocalNotificationsPlugin();
  final List<Reminder> _reminders = [];

  List<Reminder> get reminders => _reminders.toList();

  Future<void> initializeNotifications() async {
    const AndroidInitializationSettings initializationSettingsAndroid =
    AndroidInitializationSettings('app_icon');
    const DarwinInitializationSettings initializationSettingsIOS =
    DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );
    const InitializationSettings initializationSettings = InitializationSettings(
      android: initializationSettingsAndroid,
      iOS: initializationSettingsIOS,
    );
    await _flutterLocalNotificationsPlugin.initialize(initializationSettings);
  }

  Future<void> scheduleNotification(
      String title, DateTime scheduledTime) async {
    final int id = DateTime.now().millisecondsSinceEpoch % 100000;
    final tz.TZDateTime tzScheduledTime =
    tz.TZDateTime.from(scheduledTime, tz.local);

    const AndroidNotificationDetails androidDetails = AndroidNotificationDetails(
      'reminder_channel',
      'Reminder Notifications',
      importance: Importance.max,
      priority: Priority.high,
    );
    const DarwinNotificationDetails iosDetails = DarwinNotificationDetails();
    const NotificationDetails platformDetails =
    NotificationDetails(android: androidDetails, iOS: iosDetails);

    await _flutterLocalNotificationsPlugin.zonedSchedule(
      id,
      'Nhắc nhở: $title',
      'Đã đến giờ nhắc nhở của bạn.',
      tzScheduledTime,
      platformDetails,
      uiLocalNotificationDateInterpretation:
      UILocalNotificationDateInterpretation.absoluteTime,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
    );

    _reminders.add(Reminder(
      id: id,
      title: title,
      scheduledTime: scheduledTime,
    ));
    notifyListeners();
  }

  Future<void> cancelNotification(int id) async {
    await _flutterLocalNotificationsPlugin.cancel(id);
    _reminders.removeWhere((r) => r.id == id);
    notifyListeners();
  }

  void toggleReminderActive(int id, bool isActive) {
    final reminder = _reminders.firstWhere((r) => r.id == id);
    reminder.isActive = isActive;
    if (isActive) {
      scheduleNotification(reminder.title, reminder.scheduledTime);
    } else {
      cancelNotification(id);
    }
    notifyListeners();
  }
}