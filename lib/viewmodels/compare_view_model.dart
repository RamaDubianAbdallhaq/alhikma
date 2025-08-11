
// import 'package:flutter/material.dart';
// import 'package:alhikma/Models/ComparisonResult.dart';
// import 'package:alhikma/service/AudioService.dart';
// import 'package:alhikma/service/similarity_service.dart';
// import 'package:alhikma/service/transcription_service.dart';

// class CompareViewModel extends ChangeNotifier {
//   String originalText =
//       "عن عمر بن الخطاب رضي الله عنه قال: إنما الأعمال بالنيات ...";
      
//   ComparisonResult? result;
//   String? recordedPath;
//   String editableTranscribedText = ''; // النص القابل للتعديل بعد التسجيل
//   bool isBusy = false;
//   bool hasListenedInitialAudio = false;
//   String errorMessage = '';

//   // دالة لتشغيل النص الأصلي مرة واحدة فقط
//   Future<void> playInitialAudioOnce() async {
//     if (!hasListenedInitialAudio) {
//       await AudioService.playInitialAudio('assets/audio/hadith_sample.mp3');
//       hasListenedInitialAudio = true;
//       notifyListeners();
//     }
//   }

//   // بدء التسجيل (بعد الاستماع للنص)
//   Future<void> startRecording() async {
//     if (!hasListenedInitialAudio) {
//       errorMessage = "يجب الاستماع إلى الحديث أولاً";
//       notifyListeners();
//       return;
//     }

//     errorMessage = '';
//     isBusy = true;
//     notifyListeners();

//     try {
//       recordedPath = await AudioService.record();
//     } catch (e) {
//       errorMessage = "فشل في بدء التسجيل: $e";
//     }
//     isBusy = false;
//     notifyListeners();
//   }

//   // إيقاف التسجيل والحصول على النص المحول (editable)
//   Future<void> stopRecording() async {
//     if (recordedPath == null) {
//       errorMessage = "لم يتم بدء التسجيل";
//       notifyListeners();
//       return;
//     }

//     isBusy = true;
//     notifyListeners();

//     try {
//       await AudioService.stopRecording();
//       final transcribed = await TranscriptionService.uploadAndTranscribe(recordedPath!);
//       editableTranscribedText = transcribed;
//       errorMessage = '';
//     } catch (e) {
//       errorMessage = 'فشل في التحويل إلى نص: $e';
//       editableTranscribedText = '';
//     }
//     isBusy = false;
//     notifyListeners();
//   }

//   // إعادة تشغيل التسجيل الصوتي
//   Future<void> replayRecording() async {
//     if (recordedPath != null) {
//       await AudioService.playRecording(recordedPath!);
//     }
//   }

//   // زر المقارنة: يرسل النص المعدل و يحسب التشابه
//   Future<void> compareEditedText() async {
//     if (editableTranscribedText.isEmpty) {
//       errorMessage = "لا يوجد نص للمقارنة";
//       notifyListeners();
//       return;
//     }

//     isBusy = true;
//     notifyListeners();

//     try {
//       result = SimilarityService.compare(
//         originalText,
//         editableTranscribedText,
//       );
//       errorMessage = '';
//     } catch (e) {
//       errorMessage = 'فشل في حساب التشابه: $e';
//       result = null;
//     }

//     isBusy = false;
//     notifyListeners();
//   }
// }










import 'package:flutter/material.dart';
import 'package:alhikma/Models/ComparisonResult.dart';
import 'package:alhikma/service/AudioService.dart';
import 'package:alhikma/service/similarity_service.dart';
import 'package:alhikma/service/transcription_service.dart';

class CompareViewModel extends ChangeNotifier {
  String originalText =
      "عن عمر بن الخطاب رضي الله عنه قال: إنما الأعمال بالنيات ...";
      
  ComparisonResult? result;
  String? recordedPath;
  String editableTranscribedText = ''; // النص القابل للتعديل بعد التسجيل
  bool isBusy = false;
  bool hasListenedInitialAudio = false;
  String errorMessage = '';

  // دالة لتشغيل النص الأصلي مرة واحدة فقط
  Future<void> playInitialAudioOnce() async {
    if (!hasListenedInitialAudio) {
      await AudioService.playInitialAudio('assets/audio/hadith1.mp3');
      // await AudioService.playInitialAudio('assets/audio/hadith_sample.mp3');
      hasListenedInitialAudio = true;
      notifyListeners();
    }
  }

  // بدء التسجيل (بعد الاستماع للنص)
  Future<void> startRecording() async {
    if (!hasListenedInitialAudio) {
      errorMessage = "يجب الاستماع إلى الحديث أولاً";
      notifyListeners();
      return;
    }

    errorMessage = '';
    isBusy = true;
    notifyListeners();

    try {
      recordedPath = await AudioService.record();
    } catch (e) {
      errorMessage = "فشل في بدء التسجيل: $e";
    }
    isBusy = false;
    notifyListeners();
  }

  // إيقاف التسجيل والحصول على النص المحول (editable)
  Future<void> stopRecording() async {
    if (recordedPath == null) {
      errorMessage = "لم يتم بدء التسجيل";
      notifyListeners();
      return;
    }

    isBusy = true;
    notifyListeners();

    try {
      await AudioService.stopRecording();
      final transcribed = await TranscriptionService.uploadAndTranscribe(recordedPath!);
      editableTranscribedText = transcribed;
      errorMessage = '';
    } catch (e) {
      errorMessage = 'فشل في التحويل إلى نص: $e';
      editableTranscribedText = '';
    }
    isBusy = false;
    notifyListeners();
  }

  // إعادة تشغيل التسجيل الصوتي
  Future<void> replayRecording() async {
    if (recordedPath != null) {
      await AudioService.playRecording(recordedPath!);
    }
  }

  // زر المقارنة: يرسل النص المعدل و يحسب التشابه
  Future<void> compareEditedText() async {
    if (editableTranscribedText.isEmpty) {
      errorMessage = "لا يوجد نص للمقارنة";
      notifyListeners();
      return;
    }

    isBusy = true;
    notifyListeners();

    try {
      result = SimilarityService.compare(
        originalText,
        editableTranscribedText,
      );
      errorMessage = '';
    } catch (e) {
      errorMessage = 'فشل في حساب التشابه: $e';
      result = null;
    }

    isBusy = false;
    notifyListeners();
  }
}
