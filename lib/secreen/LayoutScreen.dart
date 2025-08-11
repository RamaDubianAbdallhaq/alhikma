// import 'package:alhikma/config/AppColors.dart';
// import 'package:flutter/material.dart';

// class BottomNavBar extends StatelessWidget {
//   final VoidCallback onListen;
//   final VoidCallback onStopListen;
//   final VoidCallback onStartRecording;
//   final VoidCallback onStopRecording;
//   final VoidCallback onPlayRecorded;
//   final VoidCallback onStopPlayRecorded;
//   final VoidCallback onTranscribe;
//   final bool isPlaying;
//   final bool isRecording;
//   final bool isPlayingRecorded;

//   const BottomNavBar({
//     super.key,
//     required this.onListen,
//     required this.onStopListen,
//     required this.onStartRecording,
//     required this.onStopRecording,
//     required this.onPlayRecorded,
//     required this.onStopPlayRecorded,
//     required this.onTranscribe,
//     required this.isPlaying,
//     required this.isRecording,
//     required this.isPlayingRecorded,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       // height: 70,
//       // decoration: BoxDecoration(
//       //   color: AppColors.primary,

//       //   boxShadow: [
//       //     BoxShadow(
//       //       color: Colors.black.withOpacity(0.1),
//       //       spreadRadius: 2,
//       //       blurRadius: 5,
//       //       offset: const Offset(0, -3),
//       //     ),
//       //   ],
//       // ),
//       child: BottomAppBar(
//         color: AppColors.primary,
//         elevation: 0,
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceAround,
//           children: [
//             Column(
//               children: [
//                 IconButton(
//                   icon: Icon(
//                     isPlaying ? Icons.pause_circle_filled : Icons.volume_up,
//                     size: 15,
//                     color:
//                         isPlaying
//                             ? const Color.fromARGB(255, 242, 244, 244)
//                             : const Color.fromARGB(255, 246, 245, 245),
//                   ),
//                   onPressed: isPlaying ? onStopListen : onListen,
//                   // tooltip: 'استماع الحديث',
//                 ),
//                 const Text(
//                   'استماع ',
//                   style: TextStyle(fontWeight: FontWeight.bold, fontSize: 5),
//                 ),
//               ],
//             ),

//             IconButton(
//               icon: Icon(
//                 isRecording ? Icons.stop : Icons.mic,
//                 color: isRecording ? Colors.red : Colors.grey,
//               ),
//               onPressed: isRecording ? onStopRecording : onStartRecording,
//               tooltip: 'تسجيل',
//             ),
//             IconButton(
//               icon: Icon(
//                 isPlayingRecorded ? Icons.stop : Icons.play_circle_filled,
//               ),
//               onPressed:
//                   isPlayingRecorded ? onStopPlayRecorded : onPlayRecorded,
//               tooltip: 'استماع التسجيل',
//             ),
//             IconButton(
//               icon: const Icon(Icons.send),
//               onPressed: onTranscribe,
//               tooltip: 'إرسال للتفريغ',
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:alhikma/config/AppColors.dart';
import 'package:flutter/material.dart';

class BottomNavBar extends StatelessWidget {
  final VoidCallback onListen;
  final VoidCallback onStopListen;
  final VoidCallback onStartRecording;
  final VoidCallback onStopRecording;
  final VoidCallback onPlayRecorded;
  final VoidCallback onStopPlayRecorded;
  final VoidCallback onTranscribe;
  final bool isPlaying;
  final bool isRecording;
  final bool isPlayingRecorded;

  const BottomNavBar({
    super.key,
    required this.onListen,
    required this.onStopListen,
    required this.onStartRecording,
    required this.onStopRecording,
    required this.onPlayRecorded,
    required this.onStopPlayRecorded,
    required this.onTranscribe,
    required this.isPlaying,
    required this.isRecording,
    required this.isPlayingRecorded,
  });

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      color: AppColors.primary,
      elevation: 0,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          // استماع
          GestureDetector(
            onTap: isPlaying ? onStopListen : onListen,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  isPlaying ? Icons.pause_circle_filled : Icons.volume_up,
                  size: 24,
                  color: isPlaying ? Colors.white : Colors.white,
                ),
                const SizedBox(height: 4),
                const Text(
                  'استماع',
                  style: TextStyle(color: Colors.white, fontSize: 12),
                ),
              ],
            ),
          ),
          // تسجيل
          GestureDetector(
            onTap: isRecording ? onStopRecording : onStartRecording,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  isRecording ? Icons.stop : Icons.mic,
                  size: 24,
                  color: isRecording ? Colors.red : Colors.white,
                ),
                const SizedBox(height: 4),
                const Text(
                  'تسميع',
                  style: TextStyle(color: Colors.white, fontSize: 12),
                ),
              ],
            ),
          ),
          // استماع التسجيل
          GestureDetector(
            onTap: isPlayingRecorded ? onStopPlayRecorded : onPlayRecorded,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  isPlayingRecorded ? Icons.stop : Icons.play_circle_filled,
                  size: 24,
                  color: Colors.white,
                ),
                const SizedBox(height: 4),
                const Text(
                  'استماع التسجيل',
                  style: TextStyle(color: Colors.white, fontSize: 12),
                ),
              ],
            ),
          ),
          // إرسال
          GestureDetector(
            onTap: onTranscribe,
            child: const Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.send, size: 24, color: Colors.white),
                SizedBox(height: 4),
                Text(
                  'إرسال',
                  style: TextStyle(color: Colors.white, fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
