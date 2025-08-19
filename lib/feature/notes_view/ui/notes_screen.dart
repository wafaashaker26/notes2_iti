import 'package:flutter/material.dart';
import 'package:lab11/core/widgets/custom_card.dart';
import 'package:lab11/feature/notes_view/logic/notes_provider.dart';
import 'package:provider/provider.dart';
import '../../../project_theme.dart';
import '../../add_notes/ui/add_note_screen.dart';

class NotesScreen extends StatelessWidget {
  const NotesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Notes App"),
        centerTitle: true,
        backgroundColor: const Color(0xff548c9b),
        actions: [
          IconButton(
            icon: const Icon(Icons.brightness_6),
            onPressed: () {
              final themeProvider = Provider.of<ThemeProvider>(context, listen: false);
              themeProvider.toggleTheme(
                themeProvider.themeMode != ThemeMode.dark,
              );
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xff548c9b),
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddNoteScreen()),
          );
        },
        child: const Icon(Icons.add, color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Consumer<NotesProvider>(
          builder: (context, provider, child) {
            if (provider.notes.isEmpty) {
              return const Center(child: Text("No Notes Yet"));
            }
            return ListView.separated(
              itemBuilder: (context, index) => CustomCard(index: index),
              separatorBuilder: (context, index) => const SizedBox(height: 5),
              itemCount: provider.notes.length,
            );
          },
        ),
      ),
    );
  }
}
