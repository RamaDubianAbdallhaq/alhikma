

// // lib/repositories/remote_data_source.dart
// import 'dart:io';
// import 'package:dio/dio.dart';
// import 'package:alhikma/Models/book_model.dart';

// import 'package:alhikma/Models/HadithDetailFromBackend.dart';
// import 'package:alhikma/network/dio_helper.dart';

// class RemoteDataSource {
//   Future<List<BookModel>> fetchBooks() async {
//     final response = await DioHelper.getData(url: 'books/');
//     final data = response.data as List<dynamic>;
//     // هنا تقوم بفلترة الكتب المطلوبة من الباك إند
//     final books = data
//         .map((json) => BookModel.fromJson(json))
//         .where((book) => book.id == 1 || book.id == 2)
//         .toList();
//     return books;
//   }

//   Future<List<HadithModel>> fetchHadiths(int bookId) async {
//     final response = await DioHelper.getData(url: 'books/$bookId/hadiths/');
//     final data = response.data as List<dynamic>;
//     return data.map((json) => HadithModel.fromMap(json)).toList();
//   }

//   Future<HadithDetailFromBackend?> fetchLatestUpload(int hadithId) async {
//     try {
//       final response = await DioHelper.getData(url: 'audio/my-uploads');
//       final uploads = (response.data as List<dynamic>)
//           .map((e) => HadithDetailFromBackend.fromJson(e))
//           .where((u) => u.hadithId == hadithId)
//           .toList();

//       uploads.sort((a, b) {
//         final ad = a.createdAt ?? DateTime.fromMillisecondsSinceEpoch(0);
//         final bd = b.createdAt ?? DateTime.fromMillisecondsSinceEpoch(0);
//         return bd.compareTo(ad);
//       });

//       return uploads.isNotEmpty ? uploads.first : null;
//     } catch (e) {
//       return null;
//     }
//   }

//   Future<String> uploadRecording(int hadithId, File audioFile) async {
//     FormData formData = FormData.fromMap({
//       'hadith_id': hadithId,
//       'audio': await MultipartFile.fromFile(audioFile.path, filename: "record.mp3"),
//     });
//     final response = await DioHelper.postData(url: 'audio/upload', data: formData);
//     return response.data['transcription'];
//   }
// }
