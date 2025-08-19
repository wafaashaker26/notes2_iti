import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../feature/notes_view/logic/notes_provider.dart';

class CustomCard extends StatelessWidget {
  const CustomCard({super.key, required this.index});
  final int index;

  @override
  Widget build(BuildContext context) {
    final noteModel = context.watch<NotesProvider>().notes[index];

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Container(
              width: 5,
              height: 60,
              decoration: BoxDecoration(
                color: Color(noteModel.color),
                borderRadius: BorderRadius.circular(5),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    noteModel.title,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    noteModel.description,
                    style: TextStyle(color: Colors.grey[700]),
                  ),
                ],
              ),
            ),
            IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: () {
                context.read<NotesProvider>().deleteNote(index);
              },
            ),
          ],
        ),
      ),
    );
  }
}
