import 'dart:io';
import 'package:path_provider/path_provider.dart';

class LocalStorageService {
  // حفظ نص التفريغ كملف نصي وإرجاع المسار
  static Future<String> saveText(String baseName, String text) async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File('${dir.path}/${baseName}_${DateTime.now().millisecondsSinceEpoch}.txt');
    await file.writeAsString(text, flush: true);
    return file.path;
  }

  // نقل ملف الصوت من temp إلى مجلد التطبيق وإرجاع المسار
  static Future<String> saveAudioFile(String tmpPath) async {
    final dir = await getApplicationDocumentsDirectory();
    final ext = tmpPath.contains('.') ? tmpPath.substring(tmpPath.lastIndexOf('.')) : '.wav';
    final newPath = '${dir.path}/audio_${DateTime.now().millisecondsSinceEpoch}$ext';
    final src = File(tmpPath);
    final dest = await src.copy(newPath);
    return dest.path;
  }
}
