import 'dart:io';
import 'package:flutter_sound/flutter_sound.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

class RecorderService {
  static final _recorder = FlutterSoundRecorder();

  static Future<String> recordAndSave() async {
    await Permission.microphone.request();
    await Permission.storage.request();

    if (!await _recorder.isRecording) {
      final dir = await getTemporaryDirectory();
      final path = '${dir.path}/recorded_audio.aac';

      await _recorder.openRecorder();
      await _recorder.startRecorder(toFile: path);

      await Future.delayed(const Duration(seconds: 4));

      await _recorder.stopRecorder();
      await _recorder.closeRecorder();

      return path;
    }

    throw Exception('Failed to record');
  }
}
