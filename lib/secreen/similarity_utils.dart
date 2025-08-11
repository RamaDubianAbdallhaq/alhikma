


// class SimilarityUtils {
//   // دالة لحساب مسافة Levenshtein بين نصين
//   static int levenshtein(String s, String t) {
//     if (s == t) return 0;
//     if (s.isEmpty) return t.length;
//     if (t.isEmpty) return s.length;

//     List<List<int>> matrix = List.generate(s.length + 1, (_) => List.filled(t.length + 1, 0));

//     for (int i = 0; i <= s.length; i++) matrix[i][0] = i;
//     for (int j = 0; j <= t.length; j++) matrix[0][j] = j;

//     for (int i = 1; i <= s.length; i++) {
//       for (int j = 1; j <= t.length; j++) {
//         int cost = s[i - 1] == t[j - 1] ? 0 : 1;
//         matrix[i][j] = [
//           matrix[i - 1][j] + 1,      // حذف حرف
//           matrix[i][j - 1] + 1,      // إدخال حرف
//           matrix[i - 1][j - 1] + cost // استبدال حرف
//         ].reduce((a, b) => a < b ? a : b);
//       }
//     }
//     return matrix[s.length][t.length];
//   }

//   // دالة لحساب نسبة التشابه بناء على Levenshtein
//   static double compare(String s, String t) {
//     int distance = levenshtein(s, t);
//     int maxLen = s.length > t.length ? s.length : t.length;
//     if (maxLen == 0) return 1.0; // إذا النصوص فارغة، التشابه 100%
//     return 1.0 - distance / maxLen;
//   }
// }

















// class SimilarityUtils {
//   static int levenshtein(String s, String t) {
//     if (s == t) return 0;
//     if (s.isEmpty) return t.length;
//     if (t.isEmpty) return s.length;

//     List<List<int>> matrix = List.generate(s.length + 1, (_) => List.filled(t.length + 1, 0));

//     for (int i = 0; i <= s.length; i++) matrix[i][0] = i;
//     for (int j = 0; j <= t.length; j++) matrix[0][j] = j;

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

//   static double compare(String s, String t) {
//     int distance = levenshtein(s, t);
//     int maxLen = s.length > t.length ? s.length : t.length;
//     if (maxLen == 0) return 1.0;
//     return 1.0 - distance / maxLen;
//   }

//   static bool hasExtraWords(String spoken, String reference) {
//     final spokenWords = spoken.split(' ');
//     final referenceWords = reference.split(' ');

//     for (final word in spokenWords) {
//       if (!referenceWords.contains(word)) {
//         return true;
//       }
//     }
//     return false;
//   }
// }