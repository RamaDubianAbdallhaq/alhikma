// import 'dart:io';
// import 'package:flutter_sound/flutter_sound.dart';
// import 'package:path_provider/path_provider.dart';
// import 'package:permission_handler/permission_handler.dart';

// class AudioService {
//   static final FlutterSoundRecorder _recorder = FlutterSoundRecorder();
//   static final FlutterSoundPlayer _player = FlutterSoundPlayer();
//   static bool hasPlayedInitialAudio = false;

//   static Future<void> init() async {
//     await _recorder.openRecorder();
//     await _player.openPlayer();
//   }

//   static Future<String> record() async {
//     await Permission.microphone.request();
//     final dir = await getTemporaryDirectory();
//     final path = '${dir.path}/user_record.aac';
//     await _recorder.startRecorder(toFile: path);
//     return path;
//   }

//   static Future<void> stopRecording() async {
//     await _recorder.stopRecorder();
//   }

//   static Future<void> playInitialAudio(String assetPath) async {
//     await _player.startPlayer(fromURI: assetPath);
//     hasPlayedInitialAudio = true;
//   }

//   static Future<void> playRecording(String filePath) async {
//     await _player.startPlayer(fromURI: filePath);
//   }

//   static Future<void> stopPlaying() async {
//     await _player.stopPlayer();
//   }

//   static bool get isRecording => _recorder.isRecording;
//   static bool get isPlaying => _player.isPlaying;
// }









// lib/services/audio_service.dart

import 'dart:typed_data';
import 'package:flutter/services.dart';
import 'package:flutter_sound/flutter_sound.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

class AudioService {
  static final FlutterSoundRecorder _recorder = FlutterSoundRecorder();
  static final FlutterSoundPlayer _player = FlutterSoundPlayer();
  static bool hasPlayedInitialAudio = false;
  static String? recordedPath;

  /// فتح المسجل والمشغل - يجب استدعاؤها قبل الاستخدام
  static Future<void> init() async {
    await Permission.microphone.request();
    await _recorder.openRecorder();
    await _player.openPlayer();
  }

  /// بدء التسجيل إلى ملف مؤقت
  static Future<String> record() async {
    if (!hasPlayedInitialAudio) {
      throw Exception('يجب سماع الحديث أولاً قبل التسجيل');
    }
    final dir = await getTemporaryDirectory();
    final path = '${dir.path}/user_record.aac';

    await _recorder.startRecorder(
      toFile: path,
      codec: Codec.aacADTS,
    );

    recordedPath = path;
    return path;
  }

  /// إيقاف التسجيل
  static Future<void> stopRecording() async {
    await _recorder.stopRecorder();
  }

  /// تشغيل الصوت من ملف داخل assets (مثل الحديث)
  static Future<void> playInitialAudio(String assetPath) async {
    try {
      final byteData = await rootBundle.load(assetPath);
      final audioBytes = byteData.buffer.asUint8List();

      await _player.startPlayer(
        fromDataBuffer: audioBytes,
        codec: Codec.mp3, // تأكد من نوع الملف (mp3, aac ... إلخ)
      );

      hasPlayedInitialAudio = true;
    } catch (e) {
      print('خطأ في تشغيل الصوت: $e');
      rethrow;
    }
  }

  /// تشغيل التسجيل المحفوظ
  // static Future<void> playRecording() async {
  //   if (recordedPath == null) throw Exception('لم يتم تسجيل صوت بعد');
  //   await _player.startPlayer(
  //     fromURI: recordedPath,
  //     codec: Codec.aacADTS,
  //   );
  // }


  static Future<void> playRecording(String filePath) async {
  await _player.startPlayer(
    fromURI: filePath,
    codec: Codec.aacADTS,  // تأكد أن نوع الكوديك صحيح حسب ملفك
  );
}


  /// إيقاف التشغيل الحالي
  static Future<void> stopPlaying() async {
    if (_player.isPlaying) {
      await _player.stopPlayer();
    }
  }

  /// هل هو قيد التسجيل؟
  static bool get isRecording => _recorder.isRecording;

  /// هل هو قيد التشغيل؟
  static bool get isPlaying => _player.isPlaying;
}



// import 'package:just_audio/just_audio.dart';

// class AudioService {
//   final AudioPlayer _player = AudioPlayer();

//   Future<void> playAsset(String assetPath) async {
//     await _player.setAsset(assetPath);
//     _player.play();
//   }

//   Future<void> playFile(String filePath) async {
//     await _player.setFilePath(filePath);
//     _player.play();
//   }

//   Future<void> stop() async {
//     await _player.stop();
//   }

//   void dispose() {
//     _player.dispose();
//   }
// }
