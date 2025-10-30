// lib/models/reminder.dart

class Reminder {
  final int id;
  final String title;
  final DateTime scheduledTime;
  bool isActive;

  Reminder({
    required this.id,
    required this.title,
    required this.scheduledTime,
    this.isActive = true,
  });
}
