import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/widgets/custom_text_form_field.dart';
import '../../notes_view/logic/notes_provider.dart';
import '../logic/add_note_provider.dart';
import '../models/add_note_model.dart';

class AddNoteScreen extends StatefulWidget {
  const AddNoteScreen({super.key});

  @override
  State<AddNoteScreen> createState() => _AddNoteScreenState();
}

class _AddNoteScreenState extends State<AddNoteScreen> {
  var titleController = TextEditingController();
  var descriptionController = TextEditingController();
  var formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final notesBox = context.read<NotesProvider>().notesBox;

    return ChangeNotifierProvider(
      create: (_) => AddNoteProvider(notesBox),
      child: Consumer<AddNoteProvider>(
        builder: (context, provider, _) {
          return SafeArea(
            child: Scaffold(
              appBar: AppBar(
                title: const Text("Add Note"),
                centerTitle: true,
                backgroundColor: const Color(0xff548c9b),

              ),
              body: Form(
                key: formKey,
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomTextFormField(
                          hintText: "Title",
                          errorMsg: "Please Enter Title",
                          inputType: TextInputType.text,
                          controller1: titleController,
                          maxLines: 1,
                        ),
                        const SizedBox(height: 10),
                        CustomTextFormField(
                          hintText: "Description",
                          errorMsg: "Please Enter Description",
                          inputType: TextInputType.multiline,
                          controller1: descriptionController,
                          maxLines: 5,
                        ),
                        const SizedBox(height: 10),
                        const Text("Select Color:",
                            style: TextStyle(fontWeight: FontWeight.bold)),
                        const SizedBox(height: 5),
                        Wrap(
                          spacing: 8,
                          children: List.generate(
                            AddNoteProvider.colorList.length,
                                (index) {
                              final color = AddNoteProvider.colorList[index];
                              final isSelected = provider.selectedColor == index;
                              return GestureDetector(
                                onTap: () => provider.selectColor(index),
                                child: CircleAvatar(
                                  radius: 22,
                                  backgroundColor: color,
                                  child: isSelected
                                      ? const Icon(Icons.check,
                                      color: Colors.white)
                                      : null,
                                ),
                              );
                            },
                          ),
                        ),
                        const SizedBox(height: 20),
                        MaterialButton(
                          onPressed: () async {
                            if (formKey.currentState!.validate()) {
                              final providerNotes =
                              context.read<NotesProvider>();
                              await providerNotes.addNote(
                                AddNoteModel(
                                  title: titleController.text,
                                  description: descriptionController.text,
                                  color: provider.selectedColor != null
                                      ? AddNoteProvider.colorList[provider.selectedColor!].value
                                      : AddNoteProvider.colorList[0].value,
                                  createdAt:
                                  DateTime.now().toIso8601String(),
                                ),
                              );
                              Navigator.pop(context);
                            }
                          },
                          color: const Color(0xff548c9b),
                          minWidth: double.maxFinite,
                          shape: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide:
                            const BorderSide(color: Color(0xff548c9b)),
                          ),
                          child: const Padding(
                            padding: EdgeInsets.all(8.0),
                            child: Text(
                              "Add",
                              style: TextStyle(
                                fontSize: 25,
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
