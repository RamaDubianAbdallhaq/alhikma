import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

class AssemblyAIService {
  static const _apiKey = '080e4aada0f14a8b9f0d625cdfea9312';

  static Future<String> transcribe(String filePath) async {
    final uploadUrl = await _uploadAudio(filePath);
    final transcriptionId = await _startTranscription(uploadUrl);
    return await _getTranscriptionResult(transcriptionId);
  }

  static Future<String> _uploadAudio(String path) async {
    final audioFile = File(path);
    final bytes = await audioFile.readAsBytes();

    final response = await http.post(
      Uri.parse('https://api.assemblyai.com/v2/upload'),
      headers: {
        'authorization': _apiKey,
        'transfer-encoding': 'chunked',
      },
      body: bytes,
    );

    return jsonDecode(response.body)['upload_url'];
  }

  static Future<String> _startTranscription(String audioUrl) async {
    final response = await http.post(
      Uri.parse('https://api.assemblyai.com/v2/transcript'),
      headers: {
        'authorization': _apiKey,
        'content-type': 'application/json',
      },
      body: jsonEncode({'audio_url': audioUrl, 'language_code': 'ar'}),
    );

    return jsonDecode(response.body)['id'];
  }

  static Future<String> _getTranscriptionResult(String id) async {
    while (true) {
      final response = await http.get(
        Uri.parse('https://api.assemblyai.com/v2/transcript/$id'),
        headers: {'authorization': _apiKey},
      );

      final result = jsonDecode(response.body);
      if (result['status'] == 'completed') {
        return result['text'];
      } else if (result['status'] == 'failed') {
        throw Exception('Transcription failed');
      }

      await Future.delayed(const Duration(seconds: 3));
    }
  }
}
