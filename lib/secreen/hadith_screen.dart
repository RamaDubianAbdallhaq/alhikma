// import 'package:alhikma/secreen/LayoutScreen.dart';
// import 'package:alhikma/secreen/TranscriptionBox.dart';
// import 'package:alhikma/secreen/audio_dialog.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import '../models/hadith.dart';
// import '../viewmodels/hadith_viewmodel.dart';

// class HadithScreen extends StatelessWidget {
//   const HadithScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final hadith = Hadith(
//       id: '1',
//       title: 'عن أمير المؤمنين أبي حفص عمر بن الخطاب',
//       audioAssetPath: 'assets/audio/hadith_sample.mp3',
//       originalText:
//           'قال: سمعتُ رسولَ اللهِ ﷺ يقولُ: "إنَّما الأعمالُ بالنِّيَّات، وإنَّما لامرئٍ ما نوى، فمَن كانت هجرتُه إلى اللهِ ورسولِه، فهجرتُه إلى اللهِ ورسولِه، ومَن كانت هجرتُه لدُنيا يُصيبُها، أوِ امرأةٍ يَنكِحُها، فهجرتُه إلى ما هاجرَ إليه".',

//       text: '',
//     );

//     return ChangeNotifierProvider(
//       create: (_) => HadithViewModel(),
//       child: Consumer<HadithViewModel>(
//         builder: (context, vm, _) {
//           return Scaffold(
//             appBar: AppBar(
//               title: const Text(' حديث  النيات   '),
//               centerTitle: true,
//             ),
//             body: Column(
//               children: [
//                 const SizedBox(height: 12),
//                 Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 16),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceAround,
//                     children: [
//                       ElevatedButton.icon(
//                         onPressed: () {
//                           showDialog(
//                             context: context,
//                             builder:
//                                 (_) => AudioDialog(
//                                   onListen: () async {
//                                     await vm.playHadith(hadith);
//                                   },
//                                 ),
//                           );
//                         },
//                         icon: const Icon(Icons.volume_up),
//                         label: const Text('  150'),
//                       ),

//                       ElevatedButton.icon(
//                         onPressed: () {
//                           showDialog(
//                             context: context,
//                             builder:
//                                 (_) => AudioDialog(
//                                   onListen: () async {
//                                     await vm.playHadith(hadith);
//                                   },
//                                 ),
//                           );
//                         },
//                         icon: const Icon(Icons.volume_up),
//                         label: const Text('استمع للحديث (مرة واحدة على الأقل)'),
//                       ),
//                     ],
//                   ),
//                 ),
//                 const SizedBox(height: 12),
//                 // Padding(
//                 //   padding: const EdgeInsets.symmetric(horizontal: 16),
//                 //   child: Container(
//                 //     width: double.infinity,
//                 //     padding: const EdgeInsets.all(16),
//                 //     decoration: BoxDecoration(
//                 //       color: const Color(0xFFE8F6F8),
//                 //       borderRadius: BorderRadius.circular(12),
//                 //     ),
//                 //     child: Text(
//                 //       hadith.title,
//                 //       style: const TextStyle(fontWeight: FontWeight.w600),
//                 //     ),
//                 //   ),
//                 // ),
//                 const SizedBox(height: 12),
//                 Expanded(child: TranscriptionBox(hadith: hadith)),
//               ],
//             ),
//             bottomNavigationBar: BottomNavBar(
//               onListen: () => vm.playHadith(hadith),
//               onStopListen: () => vm.stopHadith(),
//               onStartRecording: () => vm.startRecording(),
//               onStopRecording: () => vm.stopRecording(),
//               onPlayRecorded: () => vm.playRecorded(),
//               onStopPlayRecorded: () => vm.stopPlayRecorded(),
//               onTranscribe: () => vm.transcribeAndCompare(hadith),
//               isPlaying: vm.isPlayingHadith,
//               isRecording: vm.isRecording,
//               isPlayingRecorded: vm.isPlayingRecorded,
//             ),
//           );
//         },
//       ),
//     );
//   }
// }

// lib/screen/HadithScreen.dart
///////////////////////////////////////////////////////////////////
///

// import 'package:alhikma/secreen/LayoutScreen.dart';
// import 'package:alhikma/secreen/TranscriptionBox.dart';
// import 'package:alhikma/secreen/audio_dialog.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import '../models/hadith.dart';
// import '../viewmodels/hadith_viewmodel.dart';

// // تعريف الألوان والثوابت
// const Color kPrimaryColor = Color(0xFF4CADA7);
// const Color kBackgroundColor = Color(0xFFE8F6F8);
// const Color kCardColor = Colors.white;
// const Color kTextColor = Color(0xFF333333);
// const Color kNarratorCardColor = Color(0xFFE8F6F8);
// const Color kButtonColor = Color(0xFF5D9C96);

// class HadithScreen extends StatelessWidget {
//   const HadithScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final hadith = Hadith(
//       id: '1',
//       title: 'عن أمير المؤمنين أبي حفص عمر بن الخطاب',
//       audioAssetPath: 'assets/audio/hadith_sample.mp3',
//       originalText:
//           'قال: سمعتُ رسولَ اللهِ ﷺ يقولُ: "إنَّما الأعمالُ بالنِّيَّات، وإنَّما لامرئٍ ما نوى، فمَن كانت هجرتُه إلى اللهِ ورسولِه، فهجرتُه إلى اللهِ ورسولِه، ومَن كانت هجرتُه لدُنيا يُصيبُها، أوِ امرأةٍ يَنكِحُها، فهجرتُه إلى ما هاجرَ إليه".',
//       text: '',
//     );

//     return ChangeNotifierProvider(
//       create: (_) => HadithViewModel(),
//       child: Consumer<HadithViewModel>(
//         builder: (context, vm, _) {
//           return Scaffold(
//             backgroundColor: kBackgroundColor,
//             appBar: AppBar(
//               backgroundColor: kPrimaryColor,
//               leading: IconButton(
//                 icon: const Icon(Icons.arrow_back, color: Colors.white),
//                 onPressed: () {
//                   // TODO: Handle back button
//                 },
//               ),
//               title: const Text(
//                 'حديث النيات',
//                 style: TextStyle(
//                   color: Colors.white,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               centerTitle: true,
//               actions: const [
//                 Padding(
//                   padding: EdgeInsets.symmetric(horizontal: 16),
//                   child: Icon(Icons.person, color: Colors.white),
//                 ),
//               ],
//             ),
//             body: SingleChildScrollView(
//               padding: const EdgeInsets.all(16),
//               child: Column(
//                 children: [
//                   // بطاقة التنبيه (150)
//                   Container(
//                     width: double.infinity,
//                     padding: const EdgeInsets.all(16),
//                     margin: const EdgeInsets.only(bottom: 16),
//                     decoration: BoxDecoration(
//                       color: kNarratorCardColor,
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: Row(
//                       children: [
//                         const Icon(Icons.volume_up, color: kPrimaryColor),
//                         const SizedBox(width: 8),
//                         const Text(
//                           '150',
//                           style: TextStyle(
//                             fontWeight: FontWeight.bold,
//                             fontSize: 16,
//                             color: kTextColor,
//                           ),
//                         ),
//                         const Spacer(),
//                         ElevatedButton(
//                           onPressed: () {
//                             // نفس المنطق الأصلي
//                             showDialog(
//                               context: context,
//                               builder:
//                                   (_) => AudioDialog(
//                                     onListen: () async {
//                                       await vm.playHadith(hadith);
//                                     },
//                                   ),
//                             );
//                           },
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: kButtonColor,
//                             foregroundColor: Colors.white,
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(8),
//                             ),
//                           ),
//                           child: const Text('استمع'),
//                         ),
//                       ],
//                     ),
//                   ),

//                   // بطاقة الراوي
//                   Container(
//                     width: double.infinity,
//                     padding: const EdgeInsets.all(16),
//                     margin: const EdgeInsets.only(bottom: 16),
//                     decoration: BoxDecoration(
//                       color: kNarratorCardColor,
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: Text(
//                       hadith.title,
//                       style: const TextStyle(
//                         fontWeight: FontWeight.w600,
//                         color: kTextColor,
//                       ),
//                       textAlign: TextAlign.right,
//                     ),
//                   ),

//                   // بطاقة نص الحديث
//                   Container(
//                     width: double.infinity,
//                     padding: const EdgeInsets.all(16),
//                     margin: const EdgeInsets.only(bottom: 16),
//                     decoration: BoxDecoration(
//                       color: kCardColor,
//                       borderRadius: BorderRadius.circular(12),
//                       border: Border.all(color: Colors.grey.shade300),
//                     ),
//                     child: Text(
//                       hadith.originalText,
//                       style: const TextStyle(
//                         fontSize: 18,
//                         color: kTextColor,
//                         height: 1.5,
//                       ),
//                       textAlign: TextAlign.right,
//                     ),
//                   ),

//                   // هنا يأتي الـ TranscriptionBox
//                   // يمكنك تعديل TranscriptionBox ليظهر بنفس شكل البطاقة إذا لزم الأمر
//                   TranscriptionBox(hadith: hadith),
//                 ],
//               ),
//             ),
//             bottomNavigationBar: BottomNavBar(
//               onListen: () => vm.playHadith(hadith),
//               onStopListen: () => vm.stopHadith(),
//               onStartRecording: () => vm.startRecording(),
//               onStopRecording: () => vm.stopRecording(),
//               onPlayRecorded: () => vm.playRecorded(),
//               onStopPlayRecorded: () => vm.stopPlayRecorded(),
//               onTranscribe: () => vm.transcribeAndCompare(hadith),
//               isPlaying: vm.isPlayingHadith,
//               isRecording: vm.isRecording,
//               isPlayingRecorded: vm.isPlayingRecorded,
//             ),
//           );
//         },
//       ),
//     );
//   }
// }

// ////يلي فوق كمان شغال
// import 'package:alhikma/config/AppColors.dart';
// import 'package:alhikma/secreen/BottomNavBar.dart';
// import 'package:alhikma/secreen/LayoutScreen.dart';
// import 'package:alhikma/secreen/TranscriptionBox.dart';
// import 'package:alhikma/secreen/audio_dialog.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import '../models/hadith.dart';
// import '../viewmodels/hadith_viewmodel.dart';

// class HadithScreen extends StatelessWidget {
//   const HadithScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final hadith = Hadith(
//       id: '1',
//       title: 'عن أمير المؤمنين أبي حفص عمر بن الخطاب',
//       audioAssetPath: 'assets/audio/hadith_sample.mp3',
//       originalText:
//           'قال: سمعتُ رسولَ اللهِ ﷺ يقولُ: "إنَّما الأعمالُ بالنِّيَّات، وإنَّما لامرئٍ ما نوى، فمَن كانت هجرتُه إلى اللهِ ورسولِه، فهجرتُه إلى اللهِ ورسولِه، ومَن كانت هجرتُه لدُنيا يُصيبُها، أوِ امرأةٍ يَنكِحُها، فهجرتُه إلى ما هاجرَ إليه".',
//       text: '',
//     );

//     return ChangeNotifierProvider(
//       create: (_) => HadithViewModel(),
//       child: Consumer<HadithViewModel>(
//         builder: (context, vm, _) {
//           return Scaffold(
//             backgroundColor: AppColors.background,
//             appBar: AppBar(
//               backgroundColor: AppColors.primary,
//               leading: IconButton(
//                 icon: const Icon(Icons.arrow_back, color: Colors.white),
//                 onPressed: () {
//                   // TODO: Handle back button
//                 },
//               ),
//               title: const Text(
//                 'حديث النيات',
//                 style: TextStyle(
//                   color: Colors.white,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               centerTitle: true,
//               actions: [
//                 Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 16),
//                   child: Stack(
//                     alignment: Alignment.center,
//                     children: [
//                       const Icon(Icons.person, color: Colors.white, size: 28),
//                       Positioned(
//                         top: 10,
//                         right: 8,
//                         child: Container(
//                           width: 8,
//                           height: 8,
//                           decoration: BoxDecoration(
//                             color: AppColors.notificationBadge,
//                             borderRadius: BorderRadius.circular(4),
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//             body: SingleChildScrollView(
//               padding: const EdgeInsets.all(16),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.stretch,
//                 children: [
//                   // بطاقة سماع الحديث
//                   Container(
//                     padding: const EdgeInsets.all(16),
//                     margin: const EdgeInsets.only(bottom: 16),
//                     decoration: BoxDecoration(
//                       // color: AppColors.narratorCardBackground,
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.end,
//                       children: [
//                         Container(
//                           padding: const EdgeInsets.symmetric(
//                             horizontal: 8,
//                             vertical: 4,
//                           ),
//                           decoration: BoxDecoration(
//                             color: Colors.white,
//                             borderRadius: BorderRadius.circular(12),
//                           ),

//                           child: Row(
//                             children: [
//                               const Icon(
//                                 Icons.edit_note,
//                                 color: AppColors.pencilIconColor,
//                                 size: 20,
//                               ),
//                               const SizedBox(width: 4),
//                               Text(
//                                 '150',
//                                 style: TextStyle(
//                                   fontWeight: FontWeight.bold,
//                                   color: AppColors.darkText.withOpacity(0.8),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                         const Spacer(),
//                         ElevatedButton(
//                           onPressed: () {
//                             // نفس المنطق الأصلي
//                             showDialog(
//                               context: context,
//                               builder:
//                                   (_) => AudioDialog(
//                                     onListen: () async {
//                                       await vm.playHadith(hadith);
//                                     },
//                                   ),
//                             );
//                           },

//                           child: const Text(
//                             ' ! سمع الحديث النبوي',
//                             style: TextStyle(
//                               fontWeight: FontWeight.bold,
//                               fontSize: 19,
//                             ),
//                           ),
//                         ),
//                         // const Text(
//                         //   ' ! سمع الحديث النبوي',
//                         //   style: TextStyle(
//                         //     fontWeight: FontWeight.bold,
//                         //     fontSize: 19,
//                         //   ),
//                         // ),
//                         const SizedBox(width: 8),
//                         const Icon(Icons.report, color: AppColors.lightText),
//                       ],
//                     ),
//                   ),

//                   // بطاقة الراوي
//                   Container(
//                     width: double.infinity,
//                     padding: const EdgeInsets.all(16),
//                     margin: const EdgeInsets.only(bottom: 16),
//                     decoration: BoxDecoration(
//                       color: AppColors.transparentCardBackground,
//                       borderRadius: BorderRadius.circular(12),
//                       border: Border.all(color: Colors.grey.shade300),
//                     ),
//                     child: Text(
//                       hadith.title,
//                       style: const TextStyle(
//                         fontWeight: FontWeight.w600,
//                         color: AppColors.text,
//                         fontSize: 18,
//                         height: 1.5,
//                       ),
//                       textAlign: TextAlign.right,
//                     ),
//                   ),

//                   // بطاقة نص الحديث
//                   Container(
//                     width: double.infinity,
//                     padding: const EdgeInsets.all(16),
//                     margin: const EdgeInsets.only(bottom: 16),
//                     decoration: BoxDecoration(
//                       color: AppColors.transparentCardBackground,
//                       borderRadius: BorderRadius.circular(12),
//                       border: Border.all(color: Colors.grey.shade300),
//                     ),
//                     child: Text(
//                       hadith.originalText,
//                       style: const TextStyle(
//                         fontSize: 18,
//                         color: AppColors.darkText,
//                         height: 1.5,
//                       ),
//                       textAlign: TextAlign.right,
//                     ),
//                   ),

//                   // زر عرض النتيجة
//                   ElevatedButton(
//                     onPressed: () {
//                       // TODO: Handle 'عرض النتيجة' action
//                     },
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.grey.shade400,
//                       foregroundColor: AppColors.darkText,
//                       padding: const EdgeInsets.symmetric(vertical: 12),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                     ),
//                     child: const Text(
//                       'عرض النتيجة',
//                       style: TextStyle(fontWeight: FontWeight.bold),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             bottomNavigationBar: BottomNavBar(
//               onListen: () {
//                 // نفس المنطق الأصلي
//                 showDialog(
//                   context: context,
//                   builder:
//                       (_) => AudioDialog(
//                         onListen: () async {
//                           await vm.playHadith(hadith);
//                         },
//                       ),
//                 );
//               },
//               onStopListen: () => vm.stopHadith(),
//               onStartRecording: () => vm.startRecording(),
//               onStopRecording: () => vm.stopRecording(),
//               onPlayRecorded: () => vm.playRecorded(),
//               onStopPlayRecorded: () => vm.stopPlayRecorded(),
//               onTranscribe: () => vm.transcribeAndCompare(hadith),
//               isPlaying: vm.isPlayingHadith,
//               isRecording: vm.isRecording,
//               isPlayingRecorded: vm.isPlayingRecorded,
//             ),
//           );
//         },
//       ),
//     );
//   }
// }

// lib/screen/HadithScreen.dart

import 'package:alhikma/config/AppColors.dart';
import 'package:alhikma/secreen/LayoutScreen.dart';
import 'package:alhikma/secreen/TranscriptionBox.dart';
import 'package:alhikma/secreen/audio_dialog.dart';
import 'package:alhikma/secreen/BottomNavBar.dart'; // تأكد من استيراد الـ Widget الجديد
import 'package:alhikma/secreen/RecordingControls.dart'; // استيراد الـ Widget الجديد
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/hadith.dart';
import '../viewmodels/hadith_viewmodel.dart';

class HadithScreen extends StatelessWidget {
  const HadithScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final hadith = Hadith(
      id: '1',
      title: 'عن أمير المؤمنين أبي حفص عمر بن الخطاب',
      audioAssetPath: 'assets/audio/hadith_sample.mp3',
      originalText:
          'قال: سمعتُ رسولَ اللهِ ﷺ يقولُ: "إنَّما الأعمالُ بالنِّيَّات، وإنَّما لامرئٍ ما نوى، فمَن كانت هجرتُه إلى اللهِ ورسولِه، فهجرتُه إلى اللهِ ورسولِه، ومَن كانت هجرتُه لدُنيا يُصيبُها، أوِ امرأةٍ يَنكِحُها، فهجرتُه إلى ما هاجرَ إليه".',
      text: '',
    );

    return ChangeNotifierProvider(
      create: (_) => HadithViewModel(),
      child: Consumer<HadithViewModel>(
        builder: (context, vm, _) {
          return Scaffold(
            backgroundColor: AppColors.background,
            appBar: AppBar(
              backgroundColor: AppColors.primary,
              leading: IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.white),
                onPressed: () {
                  // TODO: Handle back button
                },
              ),
              title: const Text(
                'حديث النيات',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              centerTitle: true,
              actions: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      const Icon(Icons.person, color: Colors.white, size: 28),
                      Positioned(
                        top: 10,
                        right: 8,
                        child: Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: AppColors.notificationBadge,
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            body: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // بطاقة سماع الحديث
                  Container(
                    padding: const EdgeInsets.all(16),
                    margin: const EdgeInsets.only(bottom: 16),
                    decoration: BoxDecoration(
                      color: AppColors.narratorCardBackground,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        const Text(
                          'سمع الحديث النبوي',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: AppColors.darkText,
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Icon(
                          Icons.error_outline,
                          color: AppColors.primary,
                        ),
                        const Spacer(),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.edit_note,
                                color: AppColors.pencilIconColor,
                                size: 20,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                '150',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.darkText.withOpacity(0.8),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  // بطاقة الراوي
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    margin: const EdgeInsets.only(bottom: 16),
                    decoration: BoxDecoration(
                      color: AppColors.transparentCardBackground,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Text(
                      hadith.title,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        color: AppColors.darkText,
                        height: 1.5,
                      ),
                      textAlign: TextAlign.right,
                    ),
                  ),

                  // بطاقة نص الحديث
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    margin: const EdgeInsets.only(bottom: 16),
                    decoration: BoxDecoration(
                      color: AppColors.transparentCardBackground,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Text(
                      hadith.originalText,
                      style: const TextStyle(
                        fontSize: 18,
                        color: AppColors.darkText,
                        height: 1.5,
                      ),
                      textAlign: TextAlign.right,
                    ),
                  ),

                  // هنا يأتي الـ TranscriptionBox
                  TranscriptionBox(hadith: hadith),

                  // زر عرض النتيجة
                  ElevatedButton(
                    onPressed: () {
                      // TODO: Handle 'عرض النتيجة' action
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey.shade400,
                      foregroundColor: AppColors.darkText,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'عرض النتيجة',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),
            bottomNavigationBar: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // الشريط الجديد الذي يظهر عند التسجيل أو الاستماع
                RecordingControls(
                  isRecording: vm.isRecording,
                  isPlaying: vm.isPlayingHadith || vm.isPlayingRecorded,
                  duration: vm.duration, // الآن يأتي من الـ ViewModel
                   audioAmplitudes: vm.audioAmplitudes, // الآن يأتي من الـ ViewModel
                ),
                BottomNavBar(
                  onListen: () => vm.playHadith(hadith),
                  onStopListen: () => vm.stopHadith(),
                  onStartRecording: () => vm.startRecording(),
                  onStopRecording: () => vm.stopRecording(),
                  onPlayRecorded: () => vm.playRecorded(),
                  onStopPlayRecorded: () => vm.stopPlayRecorded(),
                  onTranscribe: () => vm.transcribeAndCompare(hadith),
                  isPlaying: vm.isPlayingHadith,
                  isRecording: vm.isRecording,
                  isPlayingRecorded: vm.isPlayingRecorded,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
