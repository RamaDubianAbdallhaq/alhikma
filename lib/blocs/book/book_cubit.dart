import 'dart:io';
import 'package:alhikma/Models/HadithDetailFromBackend.dart';
import 'package:alhikma/Models/book_model.dart';
import 'package:alhikma/Models/hadith.dart';
import 'package:alhikma/blocs/book/book_state.dart';
import 'package:alhikma/network/dio_helper.dart';
import 'package:alhikma/repositories/bookreposetry.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dio/dio.dart';

class BookCubit extends Cubit<BookStates> {
  BookCubit() : super(BookInitialState());

  static BookCubit get(context) => BlocProvider.of(context);

  List<BookModel> books = [];
  List<HadithModel> hadiths = [];
  // HadithModel? selectedHadith;
  Hadith? selectedHadith;

  /// جلب الكتب
  Future<void> fetchBooks() async {
    emit(BookLoadingState());
    try {
      final response = await DioHelper.getData(url: 'books/');
      final data = response.data as List<dynamic>;

      books =
          data
              .map((json) => BookModel.fromJson(json))
              .where((book) => book.id == 1 || book.id == 2)
              .toList();

      emit(BookSuccessState());
    } catch (e) {
      emit(BookErrorState("فشل في جلب الكتب"));
    }
  }

  /// جلب الأحاديث حسب الكتاب
  Future<void> fetchHadiths(int bookId) async {
    emit(HadithsLoadingState());
    try {
      final response = await DioHelper.getData(url: 'books/$bookId/hadiths/');
      final data = response.data as List<dynamic>;
      hadiths = data.map((json) => HadithModel.fromJson(json)).toList();
      emit(HadithsSuccessState());
    } catch (e) {
      emit(HadithsErrorState("فشل في جلب الأحاديث"));
    }
  }

  /// يجلب تفاصيل الحديث بدمج بيانات الكتاب + آخر رفع من /audio/my-uploads
  Future<void> fetchHadithDetails({
    required int bookId,
    required int hadithId,
  }) async {
    emit(HadithDetailsLoadingState());
    try {
      // 1) لو لسه ما جبنا أحاديث الكتاب، جيبها
      if (hadiths.isEmpty) {
        final res = await DioHelper.getData(url: 'books/$bookId/hadiths');
        final list = (res.data as List<dynamic>);
        hadiths = list.map((e) => HadithModel.fromJson(e)).toList();
      }

      // 2) جيب الحديث المطلوب من أحاديث الكتاب
      final hadithModel = hadiths.firstWhere(
        (h) => h.id == hadithId,
        orElse: () => throw Exception("Hadith not found in this book"),
      );

      // 3) جيب كل رفعاتي
      final uploadsRes = await DioHelper.getData(url: 'audio/my-uploads');
      final uploadsList =
          (uploadsRes.data as List<dynamic>)
              .map((e) => HadithDetailFromBackend.fromJson(e))
              .where((u) => u.hadithId == hadithId)
              .toList();

      // خذ آخر رفع (لو موجود) بناء على created_at
      uploadsList.sort((a, b) {
        final ad = a.createdAt ?? DateTime.fromMillisecondsSinceEpoch(0);
        final bd = b.createdAt ?? DateTime.fromMillisecondsSinceEpoch(0);
        return bd.compareTo(ad);
      });
      final latest = uploadsList.isNotEmpty ? uploadsList.first : null;

      // 4) كوّن موديل Hadith للواجهة
      selectedHadith = Hadith(
        id: hadithModel.id.toString(),
        title: hadithModel.title, // من الكتاب
        originalText: hadithModel.content, // النص الأصلي من الكتاب
        text: latest?.transcription ?? '', // إن وُجد تفريغ من الباك
        audioAssetPath:
            latest?.audioFilePath ?? '', // رابط ملف الصوت (شبكة) إن وُجد
      );

      emit(HadithDetailsSuccessState());
    } catch (e) {
      emit(HadithDetailsErrorState("فشل في جلب تفاصيل الحديث"));
    }
  }

  /// رفع التسجيل الصوتي
  Future<void> uploadRecording(int hadithId, File audioFile) async {
    emit(RecordingUploadingState());
    try {
      FormData formData = FormData.fromMap({
        'hadith_id': hadithId,
        'audio': await MultipartFile.fromFile(
          audioFile.path,
          filename: "record.mp3",
        ),
      });

      final response = await DioHelper.postData(
        url: 'audio/upload',
        data: formData,
      );

      // النص المفرغ من الباك
      String transcription = response.data['transcription'];
      emit(RecordingUploadedState(transcription));
    } catch (e) {
      emit(RecordingErrorState("فشل في رفع التسجيل"));
    }
  }
}

// // lib/blocs/book/book_cubit.dart

// class BookCubit extends Cubit<BookStates> {
//   final BookRepository _bookRepository;

//   BookCubit({required BookRepository bookRepository})
//       : _bookRepository = bookRepository,
//         super(BookInitialState());

//   static BookCubit get(context) => BlocProvider.of(context);

//   List<BookModel> books = [];
//   List<HadithModel> hadiths = [];
//   Hadith? selectedHadith;

//   /// جلب الكتب
//   Future<void> fetchBooks() async {
//     emit(BookLoadingState());
//     try {
//       books = await _bookRepository.getBooks();
//       emit(BookSuccessState());
//     } catch (e) {
//       emit(BookErrorState("فشل في جلب الكتب"));
//     }
//   }

//   /// جلب الأحاديث حسب الكتاب
//   Future<void> fetchHadiths(int bookId) async {
//     emit(HadithsLoadingState());
//     try {
//       hadiths = await _bookRepository.getHadiths(bookId);
//       emit(HadithsSuccessState());
//     } catch (e) {
//       emit(HadithsErrorState("فشل في جلب الأحاديث"));
//     }
//   }

//   /// يجلب تفاصيل الحديث بدمج بيانات الكتاب + آخر رفع من /audio/my-uploads
//   Future<void> fetchHadithDetails({
//     required int bookId,
//     required int hadithId,
//   }) async {
//     emit(HadithDetailsLoadingState());
//     try {
//       selectedHadith = await _bookRepository.getHadithDetails(bookId, hadithId);
//       emit(HadithDetailsSuccessState());
//     } catch (e) {
//       emit(HadithDetailsErrorState("فشل في جلب تفاصيل الحديث"));
//     }
//   }

//   /// رفع التسجيل الصوتي
//   Future<void> uploadRecording(int hadithId, File audioFile) async {
//     emit(RecordingUploadingState());
//     try {
//       String transcription = await _bookRepository.uploadRecording(hadithId, audioFile);
//       emit(RecordingUploadedState(transcription));
//     } catch (e) {
//       emit(RecordingErrorState("فشل في رفع التسجيل"));
//     }
//   }
// }
