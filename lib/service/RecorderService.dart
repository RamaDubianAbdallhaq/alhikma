import 'dart:io';
import 'package:flutter_sound/flutter_sound.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:record/record.dart';

// class RecorderService {
//   static final _recorder = FlutterSoundRecorder();

//   static Future<String> recordAndSave() async {
//     await Permission.microphone.request();
//     await Permission.storage.request();

//     if (!await _recorder.isRecording) {
//       final dir = await getTemporaryDirectory();
//       final path = '${dir.path}/recorded_audio.aac';

//       await _recorder.openRecorder();
//       await _recorder.startRecorder(toFile: path);

//       await Future.delayed(const Duration(seconds: 4));

//       await _recorder.stopRecorder();
//       await _recorder.closeRecorder();

//       return path;
//     }

//     throw Exception('Failed to record');
//   }
// }

import 'dart:io';
import 'package:flutter_sound/flutter_sound.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

class RecorderService {
  static final FlutterSoundRecorder _recorder = FlutterSoundRecorder();
  static bool _isRecorderInitialized = false;

  // تهيئة المسجل - يجب استدعاؤها قبل بدء التسجيل
  static Future<void> init() async {
    if (!_isRecorderInitialized) {
      await Permission.microphone.request();
      await Permission.storage.request();
      await _recorder.openRecorder();
      _isRecorderInitialized = true;
    }
  }

  // بدء التسجيل
  static Future<String> startRecording() async {
    if (!_isRecorderInitialized) {
      await init();
    }

    final dir = await getTemporaryDirectory();
    final path = '${dir.path}/recorded_${DateTime.now().millisecondsSinceEpoch}.aac';

    await _recorder.startRecorder(
      toFile: path,
      codec: Codec.aacADTS,
    );

    return path;
  }

  // إيقاف التسجيل
  static Future<void> stopRecording() async {
    if (_recorder.isRecording) {
      await _recorder.stopRecorder();
    }
  }

  // هل هو قيد التسجيل؟
  static bool get isRecording => _recorder.isRecording;

  // يجب استدعاؤها عند الانتهاء من استخدام المسجل
  static Future<void> dispose() async {
    if (_isRecorderInitialized) {
      await _recorder.closeRecorder();
      _isRecorderInitialized = false;
    }
  }
}
