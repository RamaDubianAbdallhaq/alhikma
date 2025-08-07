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
