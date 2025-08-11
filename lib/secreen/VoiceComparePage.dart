// import 'package:alhikma/secreen/similarity_utils.dart';
// import 'package:alhikma/service/AssemblyService.dart';
// import 'package:alhikma/service/RecorderService.dart';
// import 'package:flutter/material.dart';

// class VoiceComparePage extends StatefulWidget {
//   const VoiceComparePage({super.key});

//   @override
//   State<VoiceComparePage> createState() => _VoiceComparePageState();
// }

// class _VoiceComparePageState extends State<VoiceComparePage> {
//   String resultText = '';
//   double similarity = 0.0;
//   bool isRecording = false;

//   final storedTexts = [
//     "السلام عليكم ورحمة الله وبركاته",
//     "بسم الله الرحمن الرحيم",
//     " وكان فضل الله عليك عظيما   ",
//   ];

//   void handleRecordAndCompare() async {
//     setState(() => isRecording = true);

//     final audioPath = await RecorderService.recordAndSave();
//     final transcribedText = await AssemblyAIService.transcribe(audioPath);

//     double maxSimilarity = 0.0;
//     for (final text in storedTexts) {
//       final score = SimilarityUtils.compare(text, transcribedText);
//       if (score > maxSimilarity) {
//         maxSimilarity = score;
//       }
//     }

//     setState(() {
//       isRecording = false;
//       resultText = transcribedText;
//       similarity = maxSimilarity;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('مقارنة الصوت مع النصوص'),
//         backgroundColor: const Color(0xFF004D59),
//         foregroundColor: Colors.white,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Container(
//           height: 400,
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.center,
//             children: [
//               const Text(
//                 'النصوص المرجعية:',
//                 style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//               ),
//               const SizedBox(height: 10),
//               Expanded(
//                 child: ListView.builder(
//                   itemCount: storedTexts.length,
//                   itemBuilder: (context, index) {
//                     return Card(
//                       elevation: 2,
//                       child: ListTile(
//                         leading: const Icon(Icons.text_snippet),
//                         title: Text(storedTexts[index]),
//                       ),
//                     );
//                   },
//                 ),
//               ),
//               const SizedBox(height: 20),
//               ElevatedButton.icon(
//                 onPressed: isRecording ? null : handleRecordAndCompare,
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor:
//                       isRecording ? Colors.grey : const Color(0xFF004D59),
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 24,
//                     vertical: 12,
//                   ),
//                 ),
//                 icon: Icon(isRecording ? Icons.mic_off : Icons.mic),
//                 label: Text(
//                   isRecording ? 'جاري التسجيل...' : 'ابدأ التسجيل',
//                   style: const TextStyle(fontSize: 16),
//                 ),
//               ),
//               const SizedBox(height: 20),
//               if (resultText.isNotEmpty)
//                 Card(
//                   color: const Color(0xFF73E6D7).withOpacity(0.2),
//                   elevation: 3,
//                   margin: const EdgeInsets.only(top: 10),
//                   child: Padding(
//                     padding: const EdgeInsets.all(12),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         const Text(
//                           'النص المحول:',
//                           style: TextStyle(fontWeight: FontWeight.bold),
//                         ),
//                         Text(resultText),
//                         const SizedBox(height: 10),
//                         Text(
//                           'نسبة التطابق: ${(similarity * 100).toStringAsFixed(2)}%',
//                           style: const TextStyle(fontSize: 16),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }




import 'package:alhikma/componnent/EditableWordsText.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/compare_view_model.dart';

class ComparePage extends StatelessWidget {
  const ComparePage({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<CompareViewModel>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("مقارنة الحديث")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          // للتأكد من التمرير لو الشاشة صغيرة
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                "الحديث الأصلي:",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text(vm.originalText),
              const SizedBox(height: 20),

              ElevatedButton(
                onPressed:
                    vm.hasListenedInitialAudio ? null : vm.playInitialAudioOnce,
                child: const Text("استمع للحديث"),
              ),
              const SizedBox(height: 10),

              ElevatedButton(
                onPressed:
                    (vm.isBusy || !vm.hasListenedInitialAudio)
                        ? null
                        : vm.startRecording,
                child: const Text("بدء التسجيل"),
              ),

              ElevatedButton(
                onPressed:
                    (vm.isBusy || vm.recordedPath == null)
                        ? null
                        : vm.stopRecording,
                child: const Text("إيقاف التسجيل"),
              ),

              ElevatedButton(
                onPressed:
                    (vm.recordedPath == null || vm.isBusy)
                        ? null
                        : vm.replayRecording,
                child: const Text("إعادة الاستماع للتسجيل"),
              ),

              const SizedBox(height: 20),

              const Text(
                "النص المحول (يمكن تعديله):",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),

              EditableWordsText(
                text: vm.editableTranscribedText,
                enabled: !vm.isBusy && vm.editableTranscribedText.isNotEmpty,
                onTextChanged: (newText) {
                  vm.editableTranscribedText = newText;
                  vm.notifyListeners();
                },
              ),

              // TextField(
              //   maxLines: 5,
              //   minLines: 3,
              //   enabled: !vm.isBusy && vm.editableTranscribedText.isNotEmpty,
              //   controller: TextEditingController(
              //       text: vm.editableTranscribedText,
              //     )
              //     ..selection = TextSelection.fromPosition(
              //       TextPosition(offset: vm.editableTranscribedText.length),
              //     ),
              //   onChanged: (val) {
              //     vm.editableTranscribedText = val;
              //     vm.notifyListeners(); // مهم لتحديث الواجهة عند تعديل النص
              //   },
              //   decoration: const InputDecoration(border: OutlineInputBorder()),
              // ),
              const SizedBox(height: 20),

              ElevatedButton(
                onPressed:
                    (vm.isBusy || vm.editableTranscribedText.isEmpty)
                        ? null
                        : vm.compareEditedText,
                child: const Text("مقارنة النص"),
              ),

              const SizedBox(height: 20),

              if (vm.errorMessage.isNotEmpty)
                Text(
                  vm.errorMessage,
                  style: const TextStyle(color: Colors.red),
                ),

              if (vm.result != null) ...[
                const Divider(),
                const Text(
                  "النص الأصلي:",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(vm.result!.originalText),
                const SizedBox(height: 10),

                const Text(
                  "النص المحول بعد التعديل:",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(vm.result!.transcribedText),
                const SizedBox(height: 10),

                Text(
                  "نسبة التشابه: ${vm.result!.similarity.toStringAsFixed(2)}%",
                ),
                if (vm.result!.extraWords.isNotEmpty) ...[
                  const SizedBox(height: 10),
                  Text("كلمات إضافية: ${vm.result!.extraWords.join(", ")}"),
                ],
              ],
            ],
          ),
        ),
      ),
    );
  }
}
