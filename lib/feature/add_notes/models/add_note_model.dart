import 'package:hive/hive.dart';

part 'add_note_model.g.dart';

@HiveType(typeId: 0)
class AddNoteModel extends HiveObject {
  @HiveField(0)
  final String title;

  @HiveField(1)
  final String description;

  @HiveField(2)
  final int color;

  @HiveField(3)
  final String createdAt;

  AddNoteModel({
    required this.title,
    required this.description,
    required this.color,
    required this.createdAt,
  });
}
