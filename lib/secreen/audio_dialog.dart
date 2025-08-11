import 'package:alhikma/secreen/BottomNavBar.dart';
import 'package:flutter/material.dart';

import 'package:alhikma/secreen/LayoutScreen.dart';
import 'package:alhikma/secreen/TranscriptionBox.dart';
import 'package:alhikma/secreen/audio_dialog.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/hadith.dart';
import '../viewmodels/hadith_viewmodel.dart';

class AudioDialog extends StatelessWidget {
  final VoidCallback onListen;
  const AudioDialog({super.key, required this.onListen});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('تنبيه'),
      content: const Text(
        'يرجى الاستماع للحديث مرة واحدة على الأقل قبل بدء التسميع.',
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.pop(context);
            onListen();
          },
          child: const Text('استماع'),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('إلغاء'),
        ),
      ],
    );
  }
}

// تعريف الألوان والثوابت
const Color kPrimaryColor = Color(0xFF4CADA7);
const Color kBackgroundColor = Color(0xFFE8F6F8);
const Color kCardColor = Colors.white;
const Color kTextColor = Color(0xFF333333);
const Color kNarratorCardColor = Color(0xFFE8F6F8);
const Color kButtonColor = Color(0xFF5D9C96);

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
            backgroundColor: kBackgroundColor,
            appBar: AppBar(
              backgroundColor: kPrimaryColor,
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
              actions: const [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: Icon(Icons.person, color: Colors.white),
                ),
              ],
            ),
            body: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  // بطاقة التنبيه (150)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    margin: const EdgeInsets.only(bottom: 16),
                    decoration: BoxDecoration(
                      color: kNarratorCardColor,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.volume_up, color: kPrimaryColor),
                        const SizedBox(width: 8),
                        const Text(
                          '150',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: kTextColor,
                          ),
                        ),
                        const Spacer(),
                        ElevatedButton(
                          onPressed: () {
                            // نفس المنطق الأصلي
                            showDialog(
                              context: context,
                              builder:
                                  (_) => AudioDialog(
                                    onListen: () async {
                                      await vm.playHadith(hadith);
                                    },
                                  ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: kButtonColor,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: const Text('استمع'),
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
                      color: kNarratorCardColor,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      hadith.title,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        color: kTextColor,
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
                      color: kCardColor,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Text(
                      hadith.originalText,
                      style: const TextStyle(
                        fontSize: 18,
                        color: kTextColor,
                        height: 1.5,
                      ),
                      textAlign: TextAlign.right,
                    ),
                  ),

                  // هنا يأتي الـ TranscriptionBox
                  // يمكنك تعديل TranscriptionBox ليظهر بنفس شكل البطاقة إذا لزم الأمر
                  TranscriptionBox(hadith: hadith),
                ],
              ),
            ),
            bottomNavigationBar: BottomNavBar(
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
          );
        },
      ),
    );
  }
}






// // lib/secreen/audio_dialog.dart
// class AudioDialog extends StatelessWidget {
//   final VoidCallback onListen;
//   const AudioDialog({super.key, required this.onListen});

//   @override
//   Widget build(BuildContext context) {
//     return AlertDialog(
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
//       content: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           const Icon(Icons.volume_up, size: 48, color: kPrimaryColor),
//           const SizedBox(height: 16),
//           const Text(
//             'تنويه',
//             style: TextStyle(
//               fontWeight: FontWeight.bold,
//               fontSize: 20,
//               color: kTextColor,
//             ),
//           ),
//           const SizedBox(height: 8),
//           const Text(
//             'قد يرد بهذا الحديث مفردات لها عدة قراءات يرجى الاستماع للحديث.',
//             textAlign: TextAlign.center,
//             style: TextStyle(color: Colors.grey),
//           ),
//           const SizedBox(height: 24),
//           ElevatedButton(
//             onPressed: () {
//               Navigator.of(context).pop();
//               onListen();
//             },
//             style: ElevatedButton.styleFrom(
//               backgroundColor: kButtonColor,
//               foregroundColor: Colors.white,
//               padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(8),
//               ),
//             ),
//             child: const Text('استمع'),
//           ),
//         ],
//       ),
//     );
//   }
// }

