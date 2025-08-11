
// import 'package:alhikma/Models/ComparisonResult.dart';
// import 'package:alhikma/utils/levenshtein.dart';

// class SimilarityService {
//   static ComparisonResult compare(String original, String transcribed) {
//     final similarity = Levenshtein.compare(original, transcribed);
//     final extraWords = _findExtraWords(original, transcribed);
//     return ComparisonResult(
//       originalText: original,
//       transcribedText: transcribed,
//       similarity: similarity * 100,
//       extraWords: extraWords,
//     );
//   }

//   static List<String> _findExtraWords(String original, String transcribed) {
//     final originalWords = original.split(RegExp(r'\s+')).toSet();
//     final transcribedWords = transcribed.split(RegExp(r'\s+'));
//     return transcribedWords.where((word) => !originalWords.contains(word)).toList();
//   }
// }
 



 // lib/services/similarity_service.dart

import 'package:alhikma/Models/ComparisonResult.dart';

import '../utils/levenshtein.dart';

class SimilarityService {
  static ComparisonResult compare(String original, String transcribed) {
    final similarity = SimilarityUtils.compare(original, transcribed);
    final extraWords = _findExtraWords(original, transcribed);
    return ComparisonResult(
      originalText: original,
      transcribedText: transcribed,
      similarity: similarity * 100,
      extraWords: extraWords,
    );
  }

  static List<String> _findExtraWords(String original, String transcribed) {
    final originalWords = original.split(RegExp(r'\s+')).toSet();
    final transcribedWords = transcribed.split(RegExp(r'\s+'));
    return transcribedWords.where((word) => !originalWords.contains(word)).toList();
  }
}
