// import 'dart:convert';
// import 'dart:io';
// import 'package:http/http.dart' as http;

// class TranscriptionService {
//   static const _apiKey = '080e4aada0f14a8b9f0d625cdfea9312';

//   static Future<String> transcribe(String filePath) async {
//     final uploadUrl = await _uploadAudio(filePath);
//     final transcriptionId = await _startTranscription(uploadUrl);
//     return await _getTranscriptionResult(transcriptionId);
//   }

//   static Future<String> _uploadAudio(String path) async {
//     final audioFile = File(path);
//     final bytes = await audioFile.readAsBytes();

//     final response = await http.post(
//       Uri.parse('https://api.assemblyai.com/v2/upload'),
//       headers: {'authorization': _apiKey, 'transfer-encoding': 'chunked'},
//       body: bytes,
//     );

//     return jsonDecode(response.body)['upload_url'];
//   }

//   static Future<String> _startTranscription(String audioUrl) async {
//     final response = await http.post(
//       Uri.parse('https://api.assemblyai.com/v2/transcript'),
//       headers: {'authorization': _apiKey, 'content-type': 'application/json'},
//       body: jsonEncode({'audio_url': audioUrl, 'language_code': 'ar'}),
//     );

//     return jsonDecode(response.body)['id'];
//   }

//   static Future<String> _getTranscriptionResult(String id) async {
//     while (true) {
//       final response = await http.get(
//         Uri.parse('https://api.assemblyai.com/v2/transcript/$id'),
//         headers: {'authorization': _apiKey},
//       );

//       final result = jsonDecode(response.body);
//       if (result['status'] == 'completed') return result['text'];
//       if (result['status'] == 'failed') throw Exception('Transcription failed');
//       await Future.delayed(const Duration(seconds: 2));
//     }
//   }
// }

import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';

class TranscriptionService {
  // استخدم مفتاحك هنا (أو اجلبه من متغير بيئة)
  static const String apiKey = '080e4aada0f14a8b9f0d625cdfea9312';

  static final Dio dio = Dio(BaseOptions(headers: {'authorization': apiKey}));

  static Future<String> uploadAndTranscribe(String filePath) async {
    final file = File(filePath);

    // رفع الملف (stream)
    final uploadRes = await dio.post(
      'https://api.assemblyai.com/v2/upload',
      data: file.openRead(),
      options: Options(
        headers: {
          'transfer-encoding': 'chunked',
          'content-type': 'application/octet-stream',
        },
        responseType: ResponseType.json,
      ),
    );

    final uploadUrl = uploadRes.data['upload_url'] as String;

    // بدء التفريغ
    final transcriptRes = await dio.post(
      'https://api.assemblyai.com/v2/transcript',
      data: jsonEncode({'audio_url': uploadUrl, 'language_code': 'ar'}),
      options: Options(headers: {'content-type': 'application/json'}),
    );

    final transcriptId = transcriptRes.data['id'] as String;

    // polling لحين الاكتمال
    while (true) {
      final pollingRes = await dio.get(
        'https://api.assemblyai.com/v2/transcript/$transcriptId',
      );
      final status = pollingRes.data['status'];
      if (status == 'completed') {
        return pollingRes.data['text'] ?? '';
      } else if (status == 'failed') {
        throw Exception('Transcription failed');
      }
      await Future.delayed(const Duration(seconds: 2));
    }
  }
}
