import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../models/note.dart';

class NoteProvider with ChangeNotifier {
  final List<Note> _notes = [];
  final Uuid _uuid = const Uuid();

  List<Note> get notes => _notes.toList();

  void addNote(String title, String content) {
    if (title.isEmpty && content.isEmpty) return;

    final newNote = Note(
      id: _uuid.v4(),
      title: title.isEmpty ? 'Ghi chú mới' : title,
      content: content,
      timestamp: DateTime.now(),
    );
    _notes.add(newNote);
    notifyListeners();
  }

  void updateNote(String id, String title, String content) {
    final index = _notes.indexWhere((note) => note.id == id);
    if (index != -1) {
      _notes[index].title = title.isEmpty ? 'Ghi chú đã sửa' : title;
      _notes[index].content = content;
      _notes[index].timestamp = DateTime.now();
      notifyListeners();
    }
  }

  void deleteNote(String id) {
    _notes.removeWhere((note) => note.id == id);
    notifyListeners();
  }
}