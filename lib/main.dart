import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:lab11/project_theme.dart';
import 'package:provider/provider.dart';

import 'feature/add_notes/models/add_note_model.dart';
import 'feature/add_notes/logic/add_note_provider.dart';
import 'feature/notes_view/logic/notes_provider.dart';
import 'feature/notes_view/ui/notes_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  Hive.registerAdapter(AddNoteModelAdapter());
  final notesBox = await Hive.openBox<AddNoteModel>('notes');

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => NotesProvider(notesBox),
        ),
        ChangeNotifierProvider(
          create: (_) => AddNoteProvider(notesBox),
        ),
        ChangeNotifierProvider(
          create: (_) => ThemeProvider(),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Notes App',
          theme: ThemeData.light(),
          darkTheme: ThemeData.dark(),
          themeMode: themeProvider.themeMode,
          home: const NotesScreen(),
        );
      },
    );
  }
}
