// // GENERATED CODE - DO NOT MODIFY BY HAND

// part of 'book_model.dart';

// // **************************************************************************
// // TypeAdapterGenerator
// // **************************************************************************

// class BookModelAdapter extends TypeAdapter<BookModel> {
//   @override
//   final int typeId = 0;

//   @override
//   BookModel read(BinaryReader reader) {
//     final numOfFields = reader.readByte();
//     final fields = <int, dynamic>{
//       for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
//     };
//     return BookModel(
//       id: fields[0] as int,
//       title: fields[1] as String,
//       description: fields[2] as String,
//       author: fields[3] as String,
//       hadiths: (fields[4] as List).cast<HadithModel>(),
//     );
//   }

//   @override
//   void write(BinaryWriter writer, BookModel obj) {
//     writer
//       ..writeByte(5)
//       ..writeByte(0)
//       ..write(obj.id)
//       ..writeByte(1)
//       ..write(obj.title)
//       ..writeByte(2)
//       ..write(obj.description)
//       ..writeByte(3)
//       ..write(obj.author)
//       ..writeByte(4)
//       ..write(obj.hadiths);
//   }

//   @override
//   int get hashCode => typeId.hashCode;

//   @override
//   bool operator ==(Object other) =>
//       identical(this, other) ||
//       other is BookModelAdapter &&
//           runtimeType == other.runtimeType &&
//           typeId == other.typeId;
// }

// class HadithModelAdapter extends TypeAdapter<HadithModel> {
//   @override
//   final int typeId = 1;

//   @override
//   HadithModel read(BinaryReader reader) {
//     final numOfFields = reader.readByte();
//     final fields = <int, dynamic>{
//       for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
//     };
//     return HadithModel(
//       id: fields[0] as int,
//       title: fields[1] as String,
//       content: fields[2] as String,
//       raawi: fields[3] as String,
//     );
//   }

//   @override
//   void write(BinaryWriter writer, HadithModel obj) {
//     writer
//       ..writeByte(4)
//       ..writeByte(0)
//       ..write(obj.id)
//       ..writeByte(1)
//       ..write(obj.title)
//       ..writeByte(2)
//       ..write(obj.content)
//       ..writeByte(3)
//       ..write(obj.raawi);
//   }

//   @override
//   int get hashCode => typeId.hashCode;

//   @override
//   bool operator ==(Object other) =>
//       identical(this, other) ||
//       other is HadithModelAdapter &&
//           runtimeType == other.runtimeType &&
//           typeId == other.typeId;
// }
