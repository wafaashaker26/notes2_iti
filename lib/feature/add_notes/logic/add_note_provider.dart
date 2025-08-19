import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../models/add_note_model.dart';

class AddNoteProvider extends ChangeNotifier {
  final Box<AddNoteModel> notesBox;
  AddNoteProvider(this.notesBox);

  static List<Color> colorList = [
    Colors.red,
    Colors.purpleAccent,
    Colors.deepPurple,
    Colors.indigoAccent,
    Colors.blue,
  ];

  int? selectedColor;
  void selectColor(int index) {
    selectedColor = index;
    notifyListeners();
  }

  Future<void> addNote(AddNoteModel note) async {
    await notesBox.add(note);
    notifyListeners();
  }

  Future<void> removeNote(int index) async {
    await notesBox.deleteAt(index);
    notifyListeners();
  }

  List<AddNoteModel> get allNotes => notesBox.values.toList();
}

