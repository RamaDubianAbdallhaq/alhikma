// class HadithDetailFromBackend {
//   final int id;
//   final int hadithId;
//   final int userId;
//   final String filePath;
//   final String transcription;
//   final String createdAt;

//   HadithDetailFromBackend({
//     required this.id,
//     required this.hadithId,
//     required this.userId,
//     required this.filePath,
//     required this.transcription,
//     required this.createdAt,
//   });

//   factory HadithDetailFromBackend.fromJson(Map<String, dynamic> json) {
//     return HadithDetailFromBackend(
//       id: json['id'] ?? 0,
//       hadithId: json['hadith_id'] ?? 0,
//       userId: json['user_id'] ?? 0,
//       filePath: json['file_path'] ?? '',
//       transcription: json['transcription'] ?? '',
//       createdAt: json['created_at'] ?? '',
//     );
//   }
// }



// lib/models/hadith_detail_backend.dart
class HadithDetailFromBackend {
  final int id;
  final int hadithId;
  final String audioFilePath;
  final String transcription;
  final DateTime? createdAt;

  HadithDetailFromBackend({
    required this.id,
    required this.hadithId,
    required this.audioFilePath,
    required this.transcription,
    this.createdAt,
  });

  factory HadithDetailFromBackend.fromJson(Map<String, dynamic> json) {
    return HadithDetailFromBackend(
      id: json['id'],
      hadithId: json['hadith_id'],
      audioFilePath: json['file_path'] ?? '',
      transcription: json['transcription'] ?? '',
      createdAt: json['created_at'] != null
          ? DateTime.tryParse(json['created_at'])
          : null,
    );
  }
}
