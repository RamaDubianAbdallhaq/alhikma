

// // lib/repositories/book_repository.dart
// import 'dart:io';

// import 'package:alhikma/repositories/RemoteDataSource.dart';
// import 'package:connectivity_plus/connectivity_plus.dart';
// import '../Models/book_model.dart';

// import '../Models/hadith.dart';
// import 'local_data_source.dart';


// class BookRepository {
//   final RemoteDataSource remote;
//   final LocalDataSource local;

//   BookRepository({required this.remote, required this.local});

//   Future<List<BookModel>> getBooks() async {
//     final connectivityResult = await (Connectivity().checkConnectivity());
//     if (connectivityResult != ConnectivityResult.none) {
//       final books = await remote.fetchBooks();
//       await local.cacheBooks(books);
//       return books;
//     } else {
//       return await local.getCachedBooks();
//     }
//   }

//   Future<List<HadithModel>> getHadiths(int bookId) async {
//     final connectivityResult = await (Connectivity().checkConnectivity());
//     if (connectivityResult != ConnectivityResult.none) {
//       final hadiths = await remote.fetchHadiths(bookId);
//       await local.cacheHadiths(bookId, hadiths);
//       return hadiths;
//     } else {
//       return await local.getCachedHadiths(bookId);
//     }
//   }

//   Future<Hadith> getHadithDetails(int bookId, int hadithId) async {
//     List<HadithModel> hadithsList = await getHadiths(bookId);
//     final hadithModel = hadithsList.firstWhere((h) => h.id == hadithId);

//     // آخر رفع إذا موجود
//     String transcription = '';
//     String audioPath = '';
//     final connectivityResult = await (Connectivity().checkConnectivity());

//     if (connectivityResult != ConnectivityResult.none) {
//       final latest = await remote.fetchLatestUpload(hadithId);
//       transcription = latest?.transcription ?? '';
//       audioPath = latest?.audioFilePath ?? '';
//     }

//     return Hadith(
//       id: hadithModel.id.toString(),
//       title: hadithModel.title,
//       originalText: hadithModel.content,
//       text: transcription,
//       audioAssetPath: audioPath,
//     );
//   }

//   Future<String> uploadRecording(int hadithId, File audioFile) async {
//     return await remote.uploadRecording(hadithId, audioFile);
//   }
// }
