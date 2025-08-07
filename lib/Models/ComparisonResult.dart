// lib/models/comparison_result.dart

class ComparisonResult {
  final String originalText;
  final String transcribedText;
  final double similarity; // بين 0 و 100
  final List<String> extraWords;

  ComparisonResult({
    required this.originalText,
    required this.transcribedText,
    required this.similarity,
    required this.extraWords,
  });
}
