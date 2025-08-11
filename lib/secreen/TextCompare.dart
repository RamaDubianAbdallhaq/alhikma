
// class TextCompareResult {
//   final String bestMatch;
//   final double similarity;
//   TextCompareResult(this.bestMatch, this.similarity);
// }

// class TextComparator {
//   static TextCompareResult compare(String text, List<String> list) {
//     String best = '';
//     double bestScore = 0.0;
//     for (final ref in list) {
//       final score = _similarity(text, ref);
//       if (score > bestScore) {
//         bestScore = score;
//         best = ref;
//       }
//     }
//     return TextCompareResult(best, bestScore * 100);
//   }

//   static double _similarity(String s1, String s2) {
//     final distance = _levenshtein(s1, s2);
//     final maxLength = s1.length > s2.length ? s1.length : s2.length;
//     return 1.0 - (distance / maxLength);
//   }

//   static int _levenshtein(String s, String t) {
//     if (s == t) return 0;
//     if (s.isEmpty) return t.length;
//     if (t.isEmpty) return s.length;

//     List<List<int>> matrix =
//         List.generate(s.length + 1, (_) => List.filled(t.length + 1, 0));

//     for (int i = 0; i <= s.length; i++) {
//       matrix[i][0] = i;
//     }
//     for (int j = 0; j <= t.length; j++) {
//       matrix[0][j] = j;
//     }

//     for (int i = 1; i <= s.length; i++) {
//       for (int j = 1; j <= t.length; j++) {
//         int cost = s[i - 1] == t[j - 1] ? 0 : 1;
//         matrix[i][j] = [
//           matrix[i - 1][j] + 1,
//           matrix[i][j - 1] + 1,
//           matrix[i - 1][j - 1] + cost
//         ].reduce((a, b) => a < b ? a : b);
//       }
//     }

//     return matrix[s.length][t.length];
//   }
// }