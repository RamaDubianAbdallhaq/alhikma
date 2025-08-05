/// ملف main.dart

import 'package:alhikma/secreen/SplashScreen.dart';
import 'package:alhikma/secreen/similarity_utils.dart';
import 'package:alhikma/service/AssemblyService.dart';
import 'package:alhikma/service/RecorderService.dart';
import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: SplashScreen());
  }
}

class VoiceComparePage extends StatefulWidget {
  const VoiceComparePage({super.key});

  @override
  State<VoiceComparePage> createState() => _VoiceComparePageState();
}

class _VoiceComparePageState extends State<VoiceComparePage> {
  String resultText = '';
  double similarity = 0.0;
  bool isRecording = false;

  final storedTexts = [
    "السلام عليكم ورحمة الله وبركاته",
    "بسم الله الرحمن الرحيم",
    "مرحبا بكم في التطبيق",
  ];

  void handleRecordAndCompare() async {
    setState(() => isRecording = true);

    final audioPath = await RecorderService.recordAndSave();
    final transcribedText = await AssemblyAIService.transcribe(audioPath);

    double maxSimilarity = 0.0;
    for (final text in storedTexts) {
      final score = SimilarityUtils.compare(text, transcribedText);
      if (score > maxSimilarity) {
        maxSimilarity = score;
      }
    }

    setState(() {
      isRecording = false;
      resultText = transcribedText;
      similarity = maxSimilarity;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('تحويل صوت ومقارنة نص')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            ElevatedButton(
              onPressed: isRecording ? null : handleRecordAndCompare,
              child: Text(isRecording ? 'جاري التسجيل...' : 'ابدأ التسجيل'),
            ),
            const SizedBox(height: 20),
            Text('النص المحول: $resultText'),
            const SizedBox(height: 10),
            Text('نسبة التطابق: ${(similarity * 100).toStringAsFixed(2)}%'),
          ],
        ),
      ),
    );
  }
}
