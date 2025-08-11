class Hadith {
  final String id;
  final String title;            // ← أضف هذا المتغير
  final String text;
  final String audioAssetPath;
  final String originalText;

  Hadith({
    required this.id,
    required this.title,          // ← أضف هذا السطر
    required this.text,
    required this.audioAssetPath,
    required this.originalText,
  });
}
