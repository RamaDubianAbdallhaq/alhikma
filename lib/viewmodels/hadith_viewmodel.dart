// import 'dart:async';

// import 'package:alhikma/service/AudioService.dart';
// import 'package:alhikma/service/RecorderService.dart';
// import 'package:alhikma/service/local_storage_service.dart';
// import 'package:alhikma/service/transcription_service.dart';
// import 'package:alhikma/utils/levenshtein.dart';
// import 'package:flutter/material.dart';
// import '../models/hadith.dart';
// import '../models/transcription_result.dart';

// class HadithViewModel extends ChangeNotifier {
//  // الخصائص الجديدة
//   String duration = '0:00';
//   List<double> audioAmplitudes = [];
//   Timer? _timer;

//   bool isPlayingHadith = false;
//   bool hasListened = false;

//   bool isRecording = false;
//   String? recordedPath;

//   bool isPlayingRecorded = false;

//   TranscriptionResult? lastResult;
//   String editableTranscribedText = '';

//   String errorMessage = '';

//   // تشغيل الحديث (من الـassets)
//   Future<void> playHadith(Hadith hadith) async {
//     try {
//       await AudioService.playInitialAudio(hadith.audioAssetPath);
//       isPlayingHadith = true;
//       notifyListeners();
//     } catch (e) {
//       errorMessage = 'فشل في تشغيل الحديث: $e';
//       notifyListeners();
//     }
//   }

//  // دالة لتحديث المؤقت في كل ثانية
//   void _startTimer() {
//     int seconds = 0;
//     _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
//       seconds++;
//       duration = '0:${seconds.toString().padLeft(2, '0')}';
//       // في حالة تشغيل ملف صوتي، يمكنك تحديث الموجات هنا
//       // على سبيل المثال:
//       // audioAmplitudes = AudioService.getWaveformForCurrentPosition();
//       notifyListeners();
//     });
//   }

//   void _stopTimer() {
//     _timer?.cancel();
//     _timer = null;
//     duration = '0:00';
//     // قم بمسح الموجات الصوتية عند إيقاف التشغيل
//     audioAmplitudes = [];
//     notifyListeners();
//   }

//   Future<void> stopHadith() async {
//     await AudioService.stopPlaying();
//     isPlayingHadith = false;
//     // نعتبره استمع — لأن المستخدم بدأ الاستماع / أو أوقفه
//     hasListened = true;
//     notifyListeners();
//   }

//   // تسجيل: مسموح فقط لو hasListened == true
//   Future<void> startRecording() async {
//     if (!hasListened) {
//       errorMessage = 'يجب الاستماع للحديث مرة واحدة على الأقل قبل التسجيل';
//       notifyListeners();
//       return;
//     }
//     try {
//       errorMessage = '';
//       final p = await RecorderService.startRecording();
//       recordedPath = p;
//       isRecording = true;
//       notifyListeners();
//     } catch (e) {
//       errorMessage = 'فشل في بدء التسجيل: $e';
//       notifyListeners();
//     }
//   }

//   Future<void> stopRecording() async {
//     try {
//       await RecorderService.stopRecording();
//       isRecording = false;
//       notifyListeners();
//     } catch (e) {
//       errorMessage = 'فشل في إيقاف التسجيل: $e';
//       notifyListeners();
//     }
//   }

//   Future<void> playRecorded() async {
//     if (recordedPath == null) return;
//     try {
//       await AudioService.playRecording(recordedPath!);
//       isPlayingRecorded = true;
//       notifyListeners();
//     } catch (e) {
//       errorMessage = 'فشل في تشغيل التسجيل: $e';
//       notifyListeners();
//     }
//   }

//   Future<void> stopPlayRecorded() async {
//     await AudioService.stopPlaying();
//     isPlayingRecorded = false;
//     notifyListeners();
//   }

//   // إرسال إلى AssemblyAI، حساب التشابه وحفظ الملفات
//   Future<void> transcribeAndCompare(Hadith hadith) async {
//     if (recordedPath == null) {
//       errorMessage = 'لا يوجد تسجيل لإرساله';
//       notifyListeners();
//       return;
//     }

//     isRecording = false;
//     errorMessage = '';
//     notifyListeners();

//     try {
//       final transcribed = await TranscriptionService.uploadAndTranscribe(recordedPath!);
//       if (transcribed.trim().isEmpty) {
//         errorMessage = 'لم يتم تسجيل أي كلام (النص المحول فارغ)';
//         notifyListeners();
//         return;
//       }

//       // حفظ مؤقت للنص قبل التعديل
//       editableTranscribedText = transcribed;

//       // حساب التشابه
//       final similarity = SimilarityUtils.compare(hadith.originalText, transcribed);
//       final extras = SimilarityUtils.extraWords(hadith.originalText, transcribed);

//       // حفظ الملفات محلياً
//       final savedAudio = await LocalStorageService.saveAudioFile(recordedPath!);
//       final savedText = await LocalStorageService.saveText('hadith_${hadith.id}', transcribed);

//       lastResult = TranscriptionResult(
//         text: transcribed,
//         similarity: similarity,
//         hasExtraWords: extras.isNotEmpty,
//         extraWords: extras,
//         savedAudioPath: savedAudio,
//         savedTextPath: savedText,
//       );

//       notifyListeners();
//     } catch (e) {
//       errorMessage = 'فشل في التفريغ أو المقارنة: $e';
//       notifyListeners();
//     }
//   }

//   // بعد تعديل النص في واجهة المستخدم، استدعِ هذه الدالة للمقارنة النهائية
//   Future<Map<String, dynamic>?> compareEditedText(Hadith hadith) async {
//     if (editableTranscribedText.trim().isEmpty) {
//       errorMessage = 'النص المحرر فارغ';
//       notifyListeners();
//       return null;
//     }
//     final similarity = SimilarityUtils.compare(hadith.originalText, editableTranscribedText);
//     final extras = SimilarityUtils.extraWords(hadith.originalText, editableTranscribedText);
//     final result = {
//       'similarity': similarity,
//       'extraWords': extras,
//       'originalText': hadith.originalText,
//       'transcribedText': editableTranscribedText,
//     };
//     notifyListeners();
//     return result;
//   }

//   void resetSession() {
//     isPlayingHadith = false;
//     hasListened = false;
//     isRecording = false;
//     recordedPath = null;
//     isPlayingRecorded = false;
//     lastResult = null;
//     editableTranscribedText = '';
//     errorMessage = '';
//     notifyListeners();
//   }

//   @override
//   void dispose() {
//       _stopTimer();
//     // لا يوجد dispose في AudioService لأنه لا يتم إنشاؤه ككائن
//     super.dispose();
//   }
// }

/////يلي فوق شغال

// lib/viewmodels/hadith_viewmodel.dart

import 'dart:async';
import 'dart:math'; // import this for Random()
import 'package:alhikma/service/AudioService.dart';
import 'package:alhikma/service/RecorderService.dart';
import 'package:alhikma/service/local_storage_service.dart';
import 'package:alhikma/service/transcription_service.dart';
import 'package:alhikma/utils/levenshtein.dart';
import 'package:flutter/material.dart';
import '../models/hadith.dart';
import '../models/transcription_result.dart';

class HadithViewModel extends ChangeNotifier {
  // الخصائص الجديدة
  String duration = '0:00';
  List<double> audioAmplitudes = [];
  Timer? _timer;

  bool isPlayingHadith = false;
  bool hasListened = false;

  bool isRecording = false;
  String? recordedPath;

  bool isPlayingRecorded = false;

  TranscriptionResult? lastResult;
  String editableTranscribedText = '';

  String errorMessage = '';

  // دالة لتحديث المؤقت في كل 100 ملي ثانية
  void _startTimer() {
    int milliseconds = 0;
    _timer = Timer.periodic(const Duration(milliseconds: 100), (timer) {
      milliseconds += 250;
      int totalSeconds = (milliseconds / 1000).truncate();
      int minutes = totalSeconds ~/ 60;
      int seconds = totalSeconds % 60;
      duration =
          '${minutes.toString().padLeft(1, '0')}:${seconds.toString().padLeft(2, '0')}';

      // هنا يتم تحديث قيم الموجات الصوتية (جزء تجريبي)
      // في التطبيق الفعلي، ستقوم بتحديث هذه القيم بناءً على الصوت الحقيقي.
      audioAmplitudes = _generateRandomAmplitudes(40);
      notifyListeners();
    });
  }

  void _stopTimer() {
    _timer?.cancel();
    _timer = null;
    duration = '0:00';
    // قم بمسح الموجات الصوتية عند إيقاف التشغيل
    audioAmplitudes = [];
    notifyListeners();
  }

  // دالة مساعدة لتوليد موجات عشوائية (هذه هي الدالة التي كانت مفقودة)
  List<double> _generateRandomAmplitudes(int count) {
    final random = Random();
    return List.generate(count, (index) => random.nextDouble());
  }

  // تشغيل الحديث (من الـassets)
  Future<void> playHadith(Hadith hadith) async {
    try {
      await AudioService.playInitialAudio(hadith.audioAssetPath);
      isPlayingHadith = true;
      hasListened = true;
      _startTimer(); // بدء المؤقت
      notifyListeners();
    } catch (e) {
      errorMessage = 'فشل في تشغيل الحديث: $e';
      notifyListeners();
    }
  }

  Future<void> stopHadith() async {
    await AudioService.stopPlaying();
    isPlayingHadith = false;
    hasListened = true;
    _stopTimer(); // إيقاف المؤقت
    notifyListeners();
  }

  // تسجيل: مسموح فقط لو hasListened == true
  Future<void> startRecording() async {
    if (!hasListened) {
      errorMessage = 'يجب الاستماع للحديث مرة واحدة على الأقل قبل التسجيل';
      notifyListeners();
      return;
    }
    try {
      errorMessage = '';
      final p = await RecorderService.startRecording();
      recordedPath = p;
      isRecording = true;
      _startTimer(); // بدء المؤقت
      notifyListeners();
    } catch (e) {
      errorMessage = 'فشل في بدء التسجيل: $e';
      notifyListeners();
    }
  }

  Future<void> stopRecording() async {
    try {
      await RecorderService.stopRecording();
      isRecording = false;
      _stopTimer(); // إيقاف المؤقت
      notifyListeners();
    } catch (e) {
      errorMessage = 'فشل في إيقاف التسجيل: $e';
      notifyListeners();
    }
  }

  Future<void> playRecorded() async {
    if (recordedPath == null) return;
    try {
      await AudioService.playRecording(recordedPath!);
      isPlayingRecorded = true;
      _startTimer(); // بدء المؤقت
      notifyListeners();
    } catch (e) {
      errorMessage = 'فشل في تشغيل التسجيل: $e';
      notifyListeners();
    }
  }

  Future<void> stopPlayRecorded() async {
    await AudioService.stopPlaying();
    isPlayingRecorded = false;
    _stopTimer(); // إيقاف المؤقت
    notifyListeners();
  }

  // إرسال إلى AssemblyAI، حساب التشابه وحفظ الملفات
  Future<void> transcribeAndCompare(Hadith hadith) async {
    if (recordedPath == null) {
      errorMessage = 'لا يوجد تسجيل لإرساله';
      notifyListeners();
      return;
    }

    isRecording = false;
    errorMessage = '';
    notifyListeners();

    try {
      final transcribed = await TranscriptionService.uploadAndTranscribe(
        recordedPath!,
      );
      if (transcribed.trim().isEmpty) {
        errorMessage = 'لم يتم تسجيل أي كلام (النص المحول فارغ)';
        notifyListeners();
        return;
      }

      // حفظ مؤقت للنص قبل التعديل
      editableTranscribedText = transcribed;

      // حساب التشابه
      final similarity = SimilarityUtils.compare(
        hadith.originalText,
        transcribed,
      );
      final extras = SimilarityUtils.extraWords(
        hadith.originalText,
        transcribed,
      );

      // حفظ الملفات محلياً
      final savedAudio = await LocalStorageService.saveAudioFile(recordedPath!);
      final savedText = await LocalStorageService.saveText(
        'hadith_${hadith.id}',
        transcribed,
      );

      lastResult = TranscriptionResult(
        text: transcribed,
        similarity: similarity,
        hasExtraWords: extras.isNotEmpty,
        extraWords: extras,
        savedAudioPath: savedAudio,
        savedTextPath: savedText,
      );

      notifyListeners();
    } catch (e) {
      errorMessage = 'فشل في التفريغ أو المقارنة: $e';
      notifyListeners();
    }
  }

  // بعد تعديل النص في واجهة المستخدم، استدعِ هذه الدالة للمقارنة النهائية
  Future<Map<String, dynamic>?> compareEditedText(Hadith hadith) async {
    if (editableTranscribedText.trim().isEmpty) {
      errorMessage = 'النص المحرر فارغ';
      notifyListeners();
      return null;
    }
    final similarity = SimilarityUtils.compare(
      hadith.originalText,
      editableTranscribedText,
    );
    final extras = SimilarityUtils.extraWords(
      hadith.originalText,
      editableTranscribedText,
    );
    final result = {
      'similarity': similarity,
      'extraWords': extras,
      'originalText': hadith.originalText,
      'transcribedText': editableTranscribedText,
    };
    notifyListeners();
    return result;
  }

  void resetSession() {
    isPlayingHadith = false;
    hasListened = false;
    isRecording = false;
    recordedPath = null;
    isPlayingRecorded = false;
    lastResult = null;
    editableTranscribedText = '';
    errorMessage = '';
    notifyListeners();
  }

  @override
  void dispose() {
    _stopTimer();
    super.dispose();
  }
}
