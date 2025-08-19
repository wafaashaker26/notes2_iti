import 'package:flutter/cupertino.dart';
import 'package:hive/hive.dart';
import '../../add_notes/models/add_note_model.dart';

class NotesProvider extends ChangeNotifier {
  final Box<AddNoteModel> notesBox;

  NotesProvider(this.notesBox);

  List<AddNoteModel> get notes => notesBox.values.toList();

  Future<void> addNote(AddNoteModel note) async {
    await notesBox.add(note);
    notifyListeners();
  }

  Future<void> deleteNote(int index) async {
    await notesBox.deleteAt(index);
    notifyListeners();
  }
}

