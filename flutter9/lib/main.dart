// lib/main.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'providers/reminder_provider.dart';
import 'screens/reminder_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  tz.initializeTimeZones();

  final reminderProvider = ReminderProvider();
  await reminderProvider.initializeNotifications();

  runApp(
    ChangeNotifierProvider(
      create: (context) => reminderProvider,
      child: const ReminderApp(),
    ),
  );
}

class ReminderApp extends StatelessWidget {
  const ReminderApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Reminder App',
      theme: ThemeData(
        primarySwatch: Colors.orange,
        useMaterial3: true,
      ),
      home: const ReminderScreen(),
    );
  }
}