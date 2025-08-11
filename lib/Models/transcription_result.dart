
// class TranscriptionResult {
//   final String text;
//   final double similarity;

//   TranscriptionResult({required this.text, required this.similarity});
// }




class TranscriptionResult {
  final String text;
  final double similarity; // 0.0 .. 1.0
  final bool hasExtraWords;
  final List<String> extraWords;
  final String? savedAudioPath;
  final String? savedTextPath;

  TranscriptionResult({
    required this.text,
    required this.similarity,
    required this.hasExtraWords,
    required this.extraWords,
    this.savedAudioPath,
    this.savedTextPath,
  });
}
