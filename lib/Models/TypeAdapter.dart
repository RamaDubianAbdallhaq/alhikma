import 'package:hive/hive.dart';


@HiveType(typeId: 0)
class BookModel {
  @HiveField(0)
  final int id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final List<HadithModel> hadiths;

  BookModel({required this.id, required this.title, required this.hadiths});

  factory BookModel.fromJson(Map<String, dynamic> json) => BookModel(
        id: json['id'],
        title: json['title'],
        hadiths: (json['hadiths'] as List<dynamic>?)
                ?.map((e) => HadithModel.fromJson(e))
                .toList() ??
            [],
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'hadiths': hadiths.map((e) => e.toJson()).toList(),
      };
}

@HiveType(typeId: 1)
class HadithModel {
  @HiveField(0)
  final int id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final String content;

  HadithModel({required this.id, required this.title, required this.content});

  factory HadithModel.fromJson(Map<String, dynamic> json) => HadithModel(
        id: json['id'],
        title: json['title'],
        content: json['content'],
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'content': content,
      };
}
