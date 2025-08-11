// import 'package:alhikma/config/AppColors.dart';
// import 'package:flutter/material.dart';

// class RecordingControls extends StatelessWidget {
//   final bool isRecording;
//   final bool isPlaying;
//   final String duration;

//   const RecordingControls({
//     super.key,
//     required this.isRecording,
//     required this.isPlaying,
//     required this.duration,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return AnimatedContainer(
//       duration: const Duration(milliseconds: 300),
//       height: (isRecording || isPlaying) ? 60 : 0,
//       curve: Curves.easeInOut,
//       padding: const EdgeInsets.symmetric(horizontal: 16),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         border: Border(
//           top: BorderSide(
//             color: Colors.grey.shade300,
//             width: 1.0,
//           ),
//         ),
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           // عرض المؤقت
//           Text(
//             duration,
//             style: const TextStyle(
//               fontSize: 18,
//               fontWeight: FontWeight.bold,
//               color: AppColors.primary,
//             ),
//           ),

//           // عرض موجات الصوت (هذا جزء تجريبي)
//           const Icon(
//             Icons.graphic_eq,
//             color: AppColors.primary,
//             size: 40,
//           ),

//           // نقطة التسجيل الحمراء (إذا كان التسجيل نشطًا)
//           if (isRecording)
//             Container(
//               width: 12,
//               height: 12,
//               decoration: BoxDecoration(
//                 color: Colors.red,
//                 borderRadius: BorderRadius.circular(6),
//               ),
//             ),
//         ],
//       ),
//     );
//   }
// }

import 'package:alhikma/config/AppColors.dart';
import 'package:alhikma/config/AudioWaveformVisualizer.dart';

import 'package:flutter/material.dart';

class RecordingControls extends StatelessWidget {
  final bool isRecording;
  final bool isPlaying;
  final String duration;
  final List<double> audioAmplitudes;

  const RecordingControls({
    super.key,
    required this.isRecording,
    required this.isPlaying,
    required this.duration,
    required this.audioAmplitudes,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      height: (isRecording || isPlaying) ? 60 : 0,
      curve: Curves.easeInOut,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10.0),
        color: AppColors.primaryButton,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, -3),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            duration,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          AudioWaveformVisualizer(
            amplitudes: audioAmplitudes,
            color: Colors.white,
          ),
          if (isRecording)
            Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(6),
              ),
            ),
        ],
      ),
    );
  }
}
