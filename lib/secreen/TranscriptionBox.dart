// import 'package:flutter/material.dart';

// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:path_provider/path_provider.dart';
// import 'package:record/record.dart';
// import '../models/hadith.dart';
// Future<void> saveAndTranscribe() async {
//   if (path == null) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(content: Text('لم يتم تسجيل شيء بعد!')),
//     );
//     return;
//   }

//   widget.presenter.markAsRecorded();

//   final result = await widget.presenter.handleTranscription(path!, widget.hadith.originalText);

//   final hasExtra = widget.presenter.containsExtraWords(result.text, widget.hadith.originalText);

//   setState(() {
//     transcribed = result.text;
//     score = result.similarity;
//   });

//   if (hasExtra) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(content: Text('تم العثور على كلمات إضافية غير موجودة في الحديث!')),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/hadith.dart';
import '../viewmodels/hadith_viewmodel.dart';

class TranscriptionBox extends StatefulWidget {
  final Hadith hadith;
  const TranscriptionBox({super.key, required this.hadith});

  @override
  State<TranscriptionBox> createState() => _TranscriptionBoxState();
}

class _TranscriptionBoxState extends State<TranscriptionBox> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<HadithViewModel>(context);

    // keep controller synced with vm.editableTranscribedText
    _controller.value = TextEditingValue(
      text: vm.editableTranscribedText,
      selection: TextSelection.fromPosition(
        TextPosition(offset: vm.editableTranscribedText.length),
      ),
    );

    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Column(
        children: [
          // Text(
          //   widget.hadith.title,
          //   style: const TextStyle(fontWeight: FontWeight.bold),
          // ),
          const SizedBox(height: 12),
          // if (vm.recordedPath != null)
          //   Card(
          //     child: ListTile(
          //       leading: const Icon(Icons.mic),
          //       title: const Text('تسجيل محفوظ'),
          //       subtitle: Text(vm.recordedPath!),
          //     ),
          //   ),
          const SizedBox(height: 12),
          TextField(
            controller: _controller,
            maxLines: 6,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              hintText: 'النص المحول ',
            ),
            onChanged: (v) {
              vm.editableTranscribedText = v;
            },
          ),
          const SizedBox(height: 100),
          Wrap(
            spacing: 10,
            children: [
              Spacer(),
              // ElevatedButton(
              //   onPressed:
              //       vm.isRecording
              //           ? () async {
              //             await vm.stopRecording();
              //           }
              //           : () async {
              //             await vm.startRecording();
              //           },
              //   child: Text(vm.isRecording ? 'إيقاف التسجيل' : 'تسجيل'),
              // ),

              // ElevatedButton(
              //   onPressed:
              //       vm.recordedPath != null
              //           ? () async {
              //             await vm.playRecorded();
              //           }
              //           : null,
              //   child: const Text('إعادة الاستماع'),
              // ),
              // ElevatedButton(
              //   onPressed:
              //       vm.recordedPath != null
              //           ? () async {
              //             await vm.transcribeAndCompare(widget.hadith);
              //           }
              //           : null,
              //   child: const Text('إرسال للتفريغ'),
              // ),
              SizedBox(width: 140, height: 100),
              ElevatedButton(
                onPressed: () async {
                  final res = await vm.compareEditedText(widget.hadith);
                  if (res == null) {
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar(content: Text(vm.errorMessage)));
                    return;
                  }
                  showDialog(
                    context: context,
                    builder:
                        (_) => AlertDialog(
                          title: const Text('نتيجة المقارنة'),
                          content: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'نسبة التشابه: ${(res['similarity'] * 100).toStringAsFixed(2)}%',
                              ),
                              const SizedBox(height: 8),
                              // if ((res['extraWords'] as List).isNotEmpty)
                              //   Text(
                              //     'كلمات إضافية: ${(res['extraWords'] as List).join(', ')}',
                              //     style: const TextStyle(color: Colors.red),
                              //   ),
                            ],
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: const Text('حسناً'),
                            ),
                          ],
                        ),
                  );
                },

                child: const Text(
                  '  عرض نتيجة  ',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          if (vm.errorMessage.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(vm.errorMessage, style: const TextStyle(color: Colors.red)),
          ],
        ],
      ),
    );
  }
}
