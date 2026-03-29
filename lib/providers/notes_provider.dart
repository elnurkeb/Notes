import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

class NotesProvider extends ChangeNotifier {
  final List<Map<String, String>> _notes = [];

  List<Map<String, String>> get notes => _notes;

  final Box _box = Hive.box('notesBox');

  NotesProvider() {
    _loadNotes();
  }

  void _loadNotes() {
    final storedNotes = _box.get('notesList', defaultValue: []);
    _notes.clear();
    for (var item in storedNotes) {
      _notes.add(Map<String, String>.from(item));
    }
    notifyListeners();
  }

  void _saveNotes() {
    _box.put('notesList', _notes);
  }

  void addNote(Map<String, String> note) {
    _notes.add(note);
    _saveNotes();
    notifyListeners();
  }

  void deleteNote(int index) {
    _notes.removeAt(index);
    _saveNotes();
    notifyListeners();
  }
}
