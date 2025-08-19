// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_note_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class AddNoteModelAdapter extends TypeAdapter<AddNoteModel> {
  @override
  final int typeId = 0;

  @override
  AddNoteModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return AddNoteModel(
      title: fields[0] as String,
      description: fields[1] as String,
      color: fields[2] as int,
      createdAt: fields[3] as String,
    );
  }

  @override
  void write(BinaryWriter writer, AddNoteModel obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.title)
      ..writeByte(1)
      ..write(obj.description)
      ..writeByte(2)
      ..write(obj.color)
      ..writeByte(3)
      ..write(obj.createdAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AddNoteModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
