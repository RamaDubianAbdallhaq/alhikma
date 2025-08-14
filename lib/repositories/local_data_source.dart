// import 'package:hive/hive.dart';
// import '../models/book_model.dart';
// import '../models/hadith.dart';

// class LocalDataSource {
//   final String booksBox = 'books_box';
//   final String hadithsBox = 'hadiths_box';

//   Future<void> cacheBooks(List<BookModel> books) async {
//     final box = await Hive.openBox<BookModel>(booksBox);
//     await box.clear();
//     for (var book in books) await box.put(book.id, book);
//     await box.close();
//   }

//   Future<List<BookModel>> getCachedBooks() async {
//     final box = await Hive.openBox<BookModel>(booksBox);
//     final books = box.values.toList();
//     await box.close();
//     return books;
//   }

//   Future<void> cacheHadiths(int bookId, List<HadithModel> hadiths) async {
//     final box = await Hive.openBox<List<HadithModel>>(hadithsBox);
//     await box.put('book_$bookId', hadiths);
//     await box.close();
//   }

//   Future<List<HadithModel>> getCachedHadiths(int bookId) async {
//     final box = await Hive.openBox<List<HadithModel>>(hadithsBox);
//     final hadiths = box.get('book_$bookId') ?? [];
//     await box.close();
//     return hadiths;
//   }
// }




// lib/repositories/local_data_source.dart
import 'package:hive/hive.dart';
import '../Models/book_model.dart';

class LocalDataSource {
  final String booksBox = 'books_box';
  final String hadithsBox = 'hadiths_box';

  Future<void> cacheBooks(List<BookModel> books) async {
    final box = await Hive.openBox<BookModel>(booksBox);
    await box.clear();
    for (var book in books) {
      await box.put(book.id, book);
    }
    await box.close();
  }

  Future<List<BookModel>> getCachedBooks() async {
    final box = await Hive.openBox<BookModel>(booksBox);
    final books = box.values.toList();
    await box.close();
    return books;
  }

  Future<void> cacheHadiths(int bookId, List<HadithModel> hadiths) async {
    final box = await Hive.openBox<List<HadithModel>>(hadithsBox);
    await box.put('book_$bookId', hadiths);
    await box.close();
  }

  Future<List<HadithModel>> getCachedHadiths(int bookId) async {
    final box = await Hive.openBox<List<HadithModel>>(hadithsBox);
    final hadiths = box.get('book_$bookId') ?? [];
    await box.close();
    return hadiths;
  }
}