// lib/screens/reminder_screen.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../providers/reminder_provider.dart';

class ReminderScreen extends StatefulWidget {
  const ReminderScreen({super.key});

  @override
  State<ReminderScreen> createState() => _ReminderScreenState();
}

class _ReminderScreenState extends State<ReminderScreen> {
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;
  final TextEditingController _titleController = TextEditingController();

  void _showDatePicker() async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (pickedDate != null) {
      setState(() {
        _selectedDate = pickedDate;
      });
      _showTimePicker();
    }
  }

  void _showTimePicker() async {
    final TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (pickedTime != null) {
      setState(() {
        _selectedTime = pickedTime;
      });
    }
  }

  void _scheduleReminder() {
    if (_titleController.text.isEmpty || _selectedDate == null || _selectedTime == null) {
      return;
    }

    final DateTime scheduledTime = DateTime(
      _selectedDate!.year,
      _selectedDate!.month,
      _selectedDate!.day,
      _selectedTime!.hour,
      _selectedTime!.minute,
    );

    Provider.of<ReminderProvider>(context, listen: false)
        .scheduleNotification(_titleController.text, scheduledTime);

    _titleController.clear();
    setState(() {
      _selectedDate = null;
      _selectedTime = null;
    });

    Navigator.of(context).pop();
  }

  void _showAddReminderSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (BuildContext ctx) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(ctx).viewInsets.bottom,
          left: 16,
          right: 16,
          top: 16,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: <Widget>[
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(labelText: 'Tiêu đề nhắc nhở'),
            ),
            Container(
              height: 70,
              child: Row(
                children: <Widget>[
                  Expanded(
                    child: Text(_selectedDate == null
                        ? 'Chưa chọn ngày'
                        : DateFormat.yMd().format(_selectedDate!)),
                  ),
                  TextButton(
                    onPressed: _showDatePicker,
                    child: const Text('Chọn ngày & giờ'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: _scheduleReminder,
              child: const Text('Lên lịch'),
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Reminder App'),
      ),
      body: Consumer<ReminderProvider>(
        builder: (context, provider, child) {
          if (provider.reminders.isEmpty) {
            return const Center(child: Text('Không có nhắc nhở nào.'));
          }
          return ListView.builder(
            itemCount: provider.reminders.length,
            itemBuilder: (ctx, index) {
              final reminder = provider.reminders[index];
              return ListTile(
                title: Text(reminder.title),
                subtitle: Text(DateFormat('dd/MM/yyyy HH:mm').format(reminder.scheduledTime)),
                trailing: IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () => provider.cancelNotification(reminder.id),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddReminderSheet,
        child: const Icon(Icons.add),
      ),
    );
  }
}