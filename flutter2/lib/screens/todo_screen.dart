import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/task.dart'; // Import Task Model

class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  final List<Task> _tasks = [];
  final TextEditingController _textFieldController = TextEditingController();
  static const String _tasksKey = 'todo_tasks';

  @override
  void initState() {
    super.initState();
    _loadTasks();
  }

  Future<void> _loadTasks() async {
    final prefs = await SharedPreferences.getInstance();
    final String? tasksString = prefs.getString(_tasksKey);

    if (tasksString != null) {
      final List<dynamic> taskListJson = jsonDecode(tasksString);
      setState(() {
        _tasks.clear();
        _tasks.addAll(taskListJson.map((json) => Task.fromJson(json)).toList());
      });
    }
  }

  Future<void> _saveTasks() async {
    final prefs = await SharedPreferences.getInstance();
    final String tasksString = jsonEncode(_tasks.map((task) => task.toJson()).toList());
    await prefs.setString(_tasksKey, tasksString);
  }


  void _addTask(String name) {
    if (name.isNotEmpty) {
      setState(() {
        _tasks.add(Task(name: name));
      });
      _textFieldController.clear();
      _saveTasks();
    }
  }

  void _toggleTaskCompletion(int index) {
    setState(() {
      _tasks[index].isCompleted = !_tasks[index].isCompleted;
    });
    _saveTasks();
  }

  void _deleteTask(int index) {
    setState(() {
      _tasks.removeAt(index);
    });
    _saveTasks();
  }

  Future<void> _displayAddDialog() async {
    return showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Thêm Công việc mới'),
          content: TextField(
            controller: _textFieldController,
            decoration: const InputDecoration(hintText: "Nhập công việc..."),
            autofocus: true,
            onSubmitted: (value) {
              _addTask(value);
              Navigator.of(context).pop();
            },
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('Hủy'),
              onPressed: () {
                _textFieldController.clear();
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              child: const Text('Thêm'),
              onPressed: () {
                _addTask(_textFieldController.text);
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Todo List (Local State)'),
      ),
      body: _tasks.isEmpty
          ? const Center(
        child: Text(
          'Không có công việc nào. Hãy thêm công việc mới!',
          style: TextStyle(fontSize: 16, color: Colors.grey),
        ),
      )
          : ListView.builder(
        itemCount: _tasks.length,
        itemBuilder: (context, index) {
          final task = _tasks[index];
          return Dismissible(
            key: Key(task.name + index.toString()),
            background: Container(
              color: Colors.red,
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: const Icon(Icons.delete, color: Colors.white),
            ),
            direction: DismissDirection.endToStart,
            onDismissed: (direction) {
              _deleteTask(index);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('${task.name} đã được xóa')),
              );
            },
            child: ListTile(
              title: Text(
                task.name,
                style: TextStyle(
                  decoration: task.isCompleted
                      ? TextDecoration.lineThrough
                      : TextDecoration.none,
                  color: task.isCompleted ? Colors.grey : null,
                ),
              ),
              leading: Checkbox(
                value: task.isCompleted,
                onChanged: (bool? value) {
                  _toggleTaskCompletion(index);
                },
              ),
              trailing: IconButton(
                icon: const Icon(Icons.delete_outline, color: Colors.red),
                onPressed: () => _deleteTask(index),
              ),
              onTap: () => _toggleTaskCompletion(index),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _displayAddDialog,
        tooltip: 'Thêm Công việc',
        child: const Icon(Icons.add),
      ),
    );
  }
}