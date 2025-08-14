// // ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:flutter/foundation.dart';

// lib/Models/book_model.dart
class BookModel {
  final int id;
  final String title;
  final String description;
  final String author;
  final List<HadithModel> hadiths;

  BookModel({
    required this.id,
    required this.title,
    required this.description,
    required this.author,
    required this.hadiths,
  });

  factory BookModel.fromJson(Map<String, dynamic> json) {
    return BookModel(
      id: json['id'],
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      author: json['author'] ?? '',
      hadiths:
          (json['hadiths'] as List<dynamic>? ?? [])
              .map((h) => HadithModel.fromJson(h))
              .toList(),
    );
  }
}

class HadithModel {
  final int id;
  final String title;
  final String content;
  final String raawi;

  HadithModel({
    required this.id,
    required this.title,
    required this.content,
    required this.raawi,
  });

  factory HadithModel.fromJson(Map<String, dynamic> json) {
    return HadithModel(
      id: json['id'],
      title: json['title'] ?? '',
      content: json['content'] ?? '',
      raawi: json['raawi'] ?? '',
    );
  }
}




// // lib/Models/book_model.dart

// import 'dart:convert';
// import 'package:flutter/foundation.dart';
// import 'package:hive/hive.dart';
// part 'book_model.g.dart';

// // part 'hadith_model.g.dart';

// @HiveType(typeId: 0)
// class BookModel extends HiveObject {
//   @HiveField(0)
//   final int id;
//   @HiveField(1)
//   final String title;
//   @HiveField(2)
//   final String description;
//   @HiveField(3)
//   final String author;
//   @HiveField(4)
//   final List<HadithModel> hadiths;

//   BookModel({
//     required this.id,
//     required this.title,
//     required this.description,
//     required this.author,
//     required this.hadiths,
//   });

//   Map<String, dynamic> toMap() {
//     return <String, dynamic>{
//       'id': id,
//       'title': title,
//       'description': description,
//       'author': author,
//       'hadiths': hadiths.map((x) => x.toMap()).toList(),
//     };
//   }

//   factory BookModel.fromMap(Map<String, dynamic> map) {
//     return BookModel(
//       id: map['id'] as int,
//       title: map['title'] as String,
//       description: map['description'] as String,
//       author: map['author'] as String,
//       hadiths: List<HadithModel>.from(
//           (map['hadiths'] as List<dynamic>).map<HadithModel>(
//         (x) => HadithModel.fromMap(x as Map<String, dynamic>),
//       )),
//     );
//   }

//   String toJson() => json.encode(toMap());

//   factory BookModel.fromJson(String source) =>
//       BookModel.fromMap(json.decode(source) as Map<String, dynamic>);

//   @override
//   String toString() {
//     return 'BookModel(id: $id, title: $title, description: $description, author: $author, hadiths: $hadiths)';
//   }

//   @override
//   bool operator ==(covariant BookModel other) {
//     if (identical(this, other)) return true;
//     return other.id == id &&
//         other.title == title &&
//         other.description == description &&
//         other.author == author &&
//         listEquals(other.hadiths, hadiths);
//   }

//   @override
//   int get hashCode {
//     return id.hashCode ^
//         title.hashCode ^
//         description.hashCode ^
//         author.hashCode ^
//         hadiths.hashCode;
//   }
// }

// // lib/Models/hadith_model.dart

// @HiveType(typeId: 1)
// class HadithModel extends HiveObject {
//   @HiveField(0)
//   final int id;
//   @HiveField(1)
//   final String title;
//   @HiveField(2)
//   final String content;
//   @HiveField(3)
//   final String raawi;

//   HadithModel({
//     required this.id,
//     required this.title,
//     required this.content,
//     required this.raawi,
//   });

//   Map<String, dynamic> toMap() {
//     return <String, dynamic>{
//       'id': id,
//       'title': title,
//       'content': content,
//       'raawi': raawi,
//     };
//   }

//   factory HadithModel.fromMap(Map<String, dynamic> map) {
//     return HadithModel(
//       id: map['id'] as int,
//       title: map['title'] as String,
//       content: map['content'] as String,
//       raawi: map['raawi'] as String,
//     );
//   }

//   factory HadithModel.fromJson(String source) =>
//       HadithModel.fromMap(json.decode(source) as Map<String, dynamic>);
// }
