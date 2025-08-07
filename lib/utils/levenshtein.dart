// class Levenshtein {
//   /// تحسب نسبة التشابه بين نصين بناءً على مسافة Levenshtein
//   /// الناتج: رقم بين 0.0 و 1.0 (كلما اقترب من 1 كانت المطابقة أعلى)
//   static double compare(String s1, String s2) {
//     final distance = _levenshtein(s1, s2);
//     final maxLength = s1.length > s2.length ? s1.length : s2.length;

//     if (maxLength == 0) return 1.0; // نصين فارغين = تطابق تام
//     return 1.0 - (distance / maxLength);
//   }

//   /// الخوارزمية الأساسية لحساب مسافة Levenshtein بين نصين
//   static int _levenshtein(String s1, String s2) {
//     final len1 = s1.length;
//     final len2 = s2.length;

//     List<List<int>> dp = List.generate(
//       len1 + 1,
//       (_) => List<int>.filled(len2 + 1, 0),
//     );

//     for (int i = 0; i <= len1; i++) dp[i][0] = i;
//     for (int j = 0; j <= len2; j++) dp[0][j] = j;

//     for (int i = 1; i <= len1; i++) {
//       for (int j = 1; j <= len2; j++) {
//         final cost = s1[i - 1] == s2[j - 1] ? 0 : 1;
//         dp[i][j] = [
//           dp[i - 1][j] + 1,     // حذف
//           dp[i][j - 1] + 1,     // إدراج
//           dp[i - 1][j - 1] + cost // استبدال
//         ].reduce((a, b) => a < b ? a : b);
//       }
//     }

//     return dp[len1][len2];
//   }
// }



// lib/utils/levenshtein.dart

class Levenshtein {
  /// تحسب نسبة التشابه بين نصين من 0 إلى 1
  static double compare(String s1, String s2) {
    final distance = _levenshteinDistance(s1, s2);
    final maxLength = s1.length > s2.length ? s1.length : s2.length;

    if (maxLength == 0) return 1.0; // نصوص فارغة = تطابق كامل
    return 1.0 - (distance / maxLength);
  }

  static int _levenshteinDistance(String s1, String s2) {
    final len1 = s1.length;
    final len2 = s2.length;

    List<List<int>> dp = List.generate(len1 + 1, (_) => List.filled(len2 + 1, 0));

    for (int i = 0; i <= len1; i++) dp[i][0] = i;
    for (int j = 0; j <= len2; j++) dp[0][j] = j;

    for (int i = 1; i <= len1; i++) {
      for (int j = 1; j <= len2; j++) {
        int cost = s1[i - 1] == s2[j - 1] ? 0 : 1;
        dp[i][j] = [
          dp[i - 1][j] + 1, // حذف
          dp[i][j - 1] + 1, // إدخال
          dp[i - 1][j - 1] + cost, // استبدال
        ].reduce((a, b) => a < b ? a : b);
      }
    }

    return dp[len1][len2];
  }
}
