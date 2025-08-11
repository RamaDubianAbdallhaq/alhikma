

// // lib/utils/levenshtein.dart

// class Levenshtein {
//   /// تحسب نسبة التشابه بين نصين من 0 إلى 1
//   static double compare(String s1, String s2) {
//     final distance = _levenshteinDistance(s1, s2);
//     final maxLength = s1.length > s2.length ? s1.length : s2.length;

//     if (maxLength == 0) return 1.0; // نصوص فارغة = تطابق كامل
//     return 1.0 - (distance / maxLength);
//   }

//   static int _levenshteinDistance(String s1, String s2) {
//     final len1 = s1.length;
//     final len2 = s2.length;

//     List<List<int>> dp = List.generate(len1 + 1, (_) => List.filled(len2 + 1, 0));

//     for (int i = 0; i <= len1; i++) dp[i][0] = i;
//     for (int j = 0; j <= len2; j++) dp[0][j] = j;

//     for (int i = 1; i <= len1; i++) {
//       for (int j = 1; j <= len2; j++) {
//         int cost = s1[i - 1] == s2[j - 1] ? 0 : 1;
//         dp[i][j] = [
//           dp[i - 1][j] + 1, // حذف
//           dp[i][j - 1] + 1, // إدخال
//           dp[i - 1][j - 1] + cost, // استبدال
//         ].reduce((a, b) => a < b ? a : b);
//       }
//     }

//     return dp[len1][len2];
//   }
// }




// class SimilarityUtils {
//   // تنظيف/تطبيع النص (حذف نقاط/فواصل، تحويل لحروف صغيرة)
//   static String _normalize(String s) {
//     return s
//         .replaceAll(RegExp(r'[^\w\u0600-\u06FF\s]'), '') // احتفظ بالعربية/إنجليزية ومسافات
//         .replaceAll(RegExp(r'\s+'), ' ')
//         .trim()
//         .toLowerCase();
//   }

//   // Levenshtein distance (قياسي)
//   static int _levenshtein(String s, String t) {
//     if (s == t) return 0;
//     if (s.isEmpty) return t.length;
//     if (t.isEmpty) return s.length;

//     final m = s.length;
//     final n = t.length;
//     List<List<int>> dp = List.generate(m + 1, (_) => List.filled(n + 1, 0));
//     for (int i = 0; i <= m; i++) dp[i][0] = i;
//     for (int j = 0; j <= n; j++) dp[0][j] = j;

//     for (int i = 1; i <= m; i++) {
//       for (int j = 1; j <= n; j++) {
//         int cost = s[i - 1] == t[j - 1] ? 0 : 1;
//         dp[i][j] = [
//           dp[i - 1][j] + 1,
//           dp[i][j - 1] + 1,
//           dp[i - 1][j - 1] + cost
//         ].reduce((a, b) => a < b ? a : b);
//       }
//     }
//     return dp[m][n];
//   }

//   // نسبة التشابه 0..1
//   static double compare(String original, String spoken) {
//     final o = _normalize(original);
//     final s = _normalize(spoken);
//     final distance = _levenshtein(o, s);
//     final maxLen = (o.length > s.length) ? o.length : s.length;
//     if (maxLen == 0) return 1.0;
//     return 1.0 - (distance / maxLen);
//   }

//   // كلمات إضافية في النطق بالنسبة للأصل
//   static List<String> extraWords(String original, String spoken) {
//     final oWords = _normalize(original).split(RegExp(r'\s+')).where((w) => w.isNotEmpty).toSet();
//     final sWords = _normalize(spoken).split(RegExp(r'\s+')).where((w) => w.isNotEmpty).toList();
//     final extras = <String>[];
//     for (final w in sWords) {
//       if (!oWords.contains(w)) extras.add(w);
//     }
//     return extras;
//   }

//   static bool hasExtraWords(String original, String spoken) {
//     return extraWords(original, spoken).isNotEmpty;
//   }
// }






class SimilarityUtils {
  static int levenshtein(String s, String t) {
    if (s == t) return 0;
    if (s.isEmpty) return t.length;
    if (t.isEmpty) return s.length;

    List<List<int>> matrix = List.generate(s.length + 1, (_) => List.filled(t.length + 1, 0));

    for (int i = 0; i <= s.length; i++) matrix[i][0] = i;
    for (int j = 0; j <= t.length; j++) matrix[0][j] = j;

    for (int i = 1; i <= s.length; i++) {
      for (int j = 1; j <= t.length; j++) {
        int cost = s[i - 1] == t[j - 1] ? 0 : 1;
        matrix[i][j] = [
          matrix[i - 1][j] + 1,
          matrix[i][j - 1] + 1,
          matrix[i - 1][j - 1] + cost
        ].reduce((a, b) => a < b ? a : b);
      }
    }

    return matrix[s.length][t.length];
  }

  static double compare(String s, String t) {
    int distance = levenshtein(s, t);
    int maxLen = s.length > t.length ? s.length : t.length;
    if (maxLen == 0) return 1.0;
    return 1.0 - distance / maxLen;
  }

  static bool hasExtraWords(String spoken, String reference) {
    final spokenWords = spoken.split(' ');
    final referenceWords = reference.split(' ');

    for (final word in spokenWords) {
      if (!referenceWords.contains(word)) {
        return true;
      }
    }
    return false;
  }

  // إضافة هذه الدالة التي تعيد قائمة الكلمات الزائدة
  static List<String> extraWords(String spoken, String reference) {
    final spokenWords = spoken.split(RegExp(r'\s+'));
    final referenceWords = reference.split(RegExp(r'\s+')).toSet();
    List<String> extras = [];
    for (final word in spokenWords) {
      if (!referenceWords.contains(word)) {
        extras.add(word);
      }
    }
    return extras;
  }
}
