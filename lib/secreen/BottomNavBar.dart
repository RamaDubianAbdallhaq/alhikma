// // lib/secreen/BottomNavBar.dart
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
//       height: 70,
//       decoration: BoxDecoration(
//         color: AppColors.primary,
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.1),
//             spreadRadius: 2,
//             blurRadius: 5,
//             offset: const Offset(0, -3),
//           ),
//         ],
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceAround,
//         children: [
//           _buildNavItem(
//             icon: Icons.headphones,
//             label: 'استماع',
//             onTap: onListen,
//           ),
//           _buildNavItem(
//             icon: Icons.mic,
//             label: 'تسميع',
//             onTap: onStartRecording,
//           ),
//           _buildNavItem(
//             icon: Icons.arrow_forward_ios,
//             label: 'التالي',
//             onTap: () {
//               // TODO: Handle next hadith action
//             },
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildNavItem({
//     required IconData icon,
//     required String label,
//     required VoidCallback onTap,
//   }) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(icon, color: Colors.white, size: 24),
//             const SizedBox(height: 4),
//             Text(
//               label,
//               style: const TextStyle(color: Colors.white, fontSize: 12),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
