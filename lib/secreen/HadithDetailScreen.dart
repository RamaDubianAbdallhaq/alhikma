


// import 'package:alhikma/Models/HadithDetailFromBackend.dart';
// import 'package:alhikma/Models/book_model.dart';
// import 'package:alhikma/secreen/LayoutScreen.dart';
// import 'package:alhikma/viewmodels/hadith_viewmodel.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:alhikma/blocs/book/book_cubit.dart';
// import 'package:alhikma/blocs/book/book_state.dart';
// import 'package:alhikma/config/AppColors.dart';
// import 'package:alhikma/secreen/ProfilePage.dart';
// import 'package:alhikma/secreen/TranscriptionBox.dart';
// import 'package:alhikma/secreen/audio_dialog.dart';
// import 'package:alhikma/secreen/BottomNavBar.dart';
// import 'package:alhikma/secreen/RecordingControls.dart';
// import 'package:provider/provider.dart';
// import '../models/hadith.dart';


// class HadithDetailScreen extends StatelessWidget {
//   final int hadithId;
//   const HadithDetailScreen({super.key, required this.hadithId});

//   // دالة تحويل HadithModel -> Hadith
//   Hadith convertToHadith(  HadithDetailFromBackend
//  model) {
//     return Hadith(
//       id: model.id.toString(),
//       title: model.title ?? "",
//       text: model.raawi ?? "",
//       originalText: model.content ?? "",
//       audioAssetPath: model.audio ?? "",
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return BlocProvider.value(
//       value: BookCubit.get(context)..fetchHadithDetailsFromBackend(hadithId),
//       child: BlocBuilder<BookCubit, BookStates>(
//         builder: (context, state) {
//           final cubit = BookCubit.get(context);
//           final hadithModel = cubit.selectedHadith;

//           if (state is HadithDetailsLoadingState || hadithModel == null) {
//             return const Scaffold(
//               body: Center(child: CircularProgressIndicator()),
//             );
//           }

//           if (state is HadithDetailsErrorState) {
//             return Scaffold(
//               body: Center(child: Text(state.message)),
//             );
//           }

//           // تحويل HadithModel -> Hadith
//           final hadith = convertToHadith(hadithModel);

//           return ChangeNotifierProvider(
//             create: (_) => HadithViewModel(),
//             child: Consumer<HadithViewModel>(
//               builder: (context, vm, _) {
//                 return Scaffold(
//                   backgroundColor: AppColors.background,
//                   appBar: AppBar(
//                     backgroundColor: AppColors.primary,
//                     leading: IconButton(
//                       icon: const Icon(Icons.arrow_back, color: Colors.white),
//                       onPressed: () => Navigator.of(context).pop(),
//                     ),
//                     title: const Text(
//                       'تفاصيل الحديث',
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     centerTitle: true,
//                     actions: [
//                       Builder(
//                         builder: (context) {
//                           return IconButton(
//                             icon: const Icon(
//                               Icons.person_outline,
//                               color: Colors.white,
//                               size: 30,
//                             ),
//                             onPressed: () {
//                               Scaffold.of(context).openEndDrawer();
//                             },
//                           );
//                         },
//                       ),
//                     ],
//                   ),
//                   endDrawer: const Drawer(child: ProfilePage()),
//                   body: SingleChildScrollView(
//                     padding: const EdgeInsets.all(16),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.stretch,
//                       children: [
//                         // بطاقة سماع الحديث
//                         Container(
//                           padding: const EdgeInsets.all(16),
//                           margin: const EdgeInsets.only(bottom: 16),
//                           decoration: BoxDecoration(
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                           child: Row(
//                             mainAxisAlignment: MainAxisAlignment.end,
//                             children: [
//                               Container(
//                                 padding: const EdgeInsets.symmetric(
//                                   horizontal: 8,
//                                   vertical: 4,
//                                 ),
//                                 decoration: BoxDecoration(
//                                   color: Colors.white,
//                                   borderRadius: BorderRadius.circular(12),
//                                 ),
//                                 child: Row(
//                                   children: [
//                                     const Icon(
//                                       Icons.edit_note,
//                                       color: AppColors.pencilIconColor,
//                                       size: 20,
//                                     ),
//                                     const SizedBox(width: 4),
//                                     Text(
//                                       '150',
//                                       style: TextStyle(
//                                         fontWeight: FontWeight.bold,
//                                         color: AppColors.darkText.withOpacity(0.8),
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                               const Spacer(),
//                               ElevatedButton(
//                                 onPressed: () {
//                                   showDialog(
//                                     context: context,
//                                     builder: (_) => AudioDialog(
//                                       onListen: () async {
//                                         await vm.playHadith(hadith);
//                                       },
//                                     ),
//                                   );
//                                 },
//                                 child: const Text(
//                                   '! سمع الحديث النبوي',
//                                   style: TextStyle(
//                                     fontWeight: FontWeight.bold,
//                                     fontSize: 19,
//                                   ),
//                                 ),
//                               ),
//                               const SizedBox(width: 8),
//                               const Icon(Icons.report, color: AppColors.lightText),
//                             ],
//                           ),
//                         ),

//                         // عنوان الحديث
//                         Container(
//                           width: double.infinity,
//                           padding: const EdgeInsets.all(16),
//                           margin: const EdgeInsets.only(bottom: 16),
//                           decoration: BoxDecoration(
//                             color: AppColors.transparentCardBackground,
//                             borderRadius: BorderRadius.circular(12),
//                             border: Border.all(color: Colors.grey.shade300),
//                           ),
//                           child: Text(
//                             hadith.title,
//                             style: const TextStyle(
//                               fontWeight: FontWeight.w600,
//                               color: AppColors.darkText,
//                               height: 1.5,
//                             ),
//                             textAlign: TextAlign.right,
//                           ),
//                         ),

//                         // نص الحديث من الباك
//                         Container(
//                           width: double.infinity,
//                           padding: const EdgeInsets.all(16),
//                           margin: const EdgeInsets.only(bottom: 16),
//                           decoration: BoxDecoration(
//                             color: AppColors.transparentCardBackground,
//                             borderRadius: BorderRadius.circular(12),
//                             border: Border.all(color: Colors.grey.shade300),
//                           ),
//                           child: Text(
//                             hadith.text,
//                             style: const TextStyle(
//                               fontSize: 18,
//                               color: AppColors.darkText,
//                               height: 1.5,
//                             ),
//                             textAlign: TextAlign.right,
//                           ),
//                         ),

//                         // TranscriptionBox
//                         TranscriptionBox(hadith: hadith),
//                       ],
//                     ),
//                   ),
//                   bottomNavigationBar: Column(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       RecordingControls(
//                         isRecording: vm.isRecording,
//                         isPlaying: vm.isPlayingHadith || vm.isPlayingRecorded,
//                         duration: vm.duration,
//                         audioAmplitudes: vm.audioAmplitudes,
//                       ),
//                       BottomNavBar(
//                         onListen: () => vm.playHadith(hadith),
//                         onStopListen: () => vm.stopHadith(),
//                         onStartRecording: () => vm.startRecording(),
//                         onStopRecording: () => vm.stopRecording(),
//                         onPlayRecorded: () => vm.playRecorded(),
//                         onStopPlayRecorded: () => vm.stopPlayRecorded(),
//                         onTranscribe: () => vm.transcribeAndCompare(hadith),
//                         isPlaying: vm.isPlayingHadith,
//                         isRecording: vm.isRecording,
//                         isPlayingRecorded: vm.isPlayingRecorded,
//                       ),
//                     ],
//                   ),
//                 );
//               },
//             ),
//           );
//         },
//       ),
//     );
//   }
// }



// // lib/secreen/HadithDetailScreen.dart
// import 'package:alhikma/secreen/LayoutScreen.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:provider/provider.dart';
// import 'package:alhikma/blocs/book/book_cubit.dart';
// import 'package:alhikma/blocs/book/book_state.dart';
// import 'package:alhikma/config/AppColors.dart';
// import 'package:alhikma/secreen/ProfilePage.dart';
// import 'package:alhikma/secreen/TranscriptionBox.dart';
// import 'package:alhikma/secreen/audio_dialog.dart';
// import 'package:alhikma/secreen/BottomNavBar.dart';
// import 'package:alhikma/secreen/RecordingControls.dart';
// import 'package:alhikma/viewmodels/hadith_viewmodel.dart';

// class HadithDetailScreen extends StatelessWidget {
//   final int bookId;
//   final int hadithId;
  
//   const HadithDetailScreen({super.key, required this.bookId, required this.hadithId});

//   @override
//   Widget build(BuildContext context) {
//     return BlocProvider.value(
//       value: BookCubit.get(context)..fetchHadithDetails(bookId: bookId, hadithId: hadithId),
//       child: BlocBuilder<BookCubit, BookStates>(
//         builder: (context, state) {
//           final cubit = BookCubit.get(context);
//           final hadith = cubit.selectedHadith;

//           if (state is HadithDetailsLoadingState || hadith == null) {
//             return const Scaffold(body: Center(child: CircularProgressIndicator()));
//           }
//           if (state is HadithDetailsErrorState) {
//             return Scaffold(body: Center(child: Text(state.message)));
//           }

//           return ChangeNotifierProvider(
//             create: (_) => HadithViewModel(),
//             child: Consumer<HadithViewModel>(
//               builder: (context, vm, _) {
//                 return Scaffold(
//                   backgroundColor: AppColors.background,
//                   appBar: AppBar(
//                     backgroundColor: AppColors.primary,
//                     leading: IconButton(
//                       icon: const Icon(Icons.arrow_back, color: Colors.white),
//                       onPressed: () => Navigator.of(context).pop(),
//                     ),
//                     title: const Text('تفاصيل الحديث', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
//                     centerTitle: true,
//                     actions: [
//                       Builder(builder: (context) {
//                         return IconButton(
//                           icon: const Icon(Icons.person_outline, color: Colors.white, size: 30),
//                           onPressed: () => Scaffold.of(context).openEndDrawer(),
//                         );
//                       }),
//                     ],
//                   ),
//                   endDrawer: const Drawer(child: ProfilePage()),
//                   body: SingleChildScrollView(
//                     padding: const EdgeInsets.all(16),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.stretch,
//                       children: [
//                         // بطاقة سماع الحديث
//                         Container(
//                           padding: const EdgeInsets.all(16),
//                           margin: const EdgeInsets.only(bottom: 16),
//                           decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
//                           child: Row(
//                             mainAxisAlignment: MainAxisAlignment.end,
//                             children: [
//                               Container(
//                                 padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                                 decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
//                                 child: Row(
//                                   children: [
//                                     const Icon(Icons.edit_note, color: AppColors.pencilIconColor, size: 20),
//                                     const SizedBox(width: 4),
//                                     Text('150', style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.darkText.withOpacity(0.8))),
//                                   ],
//                                 ),
//                               ),
//                               const Spacer(),
//                               ElevatedButton(
//                                 onPressed: hadith.audioAssetPath.isEmpty
//                                     ? null // ما في ملف صوت جاهز
//                                     : () {
//                                         showDialog(
//                                           context: context,
//                                           builder: (_) => AudioDialog(
//                                             onListen: () async {
//                                               await vm.playHadith(hadith);
//                                             },
//                                           ),
//                                         );
//                                       },
//                                 child: const Text('! سمع الحديث النبوي', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 19)),
//                               ),
//                               const SizedBox(width: 8),
//                               const Icon(Icons.report, color: AppColors.lightText),
//                             ],
//                           ),
//                         ),

//                         // عنوان
//                         Container(
//                           width: double.infinity,
//                           padding: const EdgeInsets.all(16),
//                           margin: const EdgeInsets.only(bottom: 16),
//                           decoration: BoxDecoration(
//                             color: AppColors.transparentCardBackground,
//                             borderRadius: BorderRadius.circular(12),
//                             border: Border.all(color: Colors.grey.shade300),
//                           ),
//                           child: Text(hadith.title,
//                               style: const TextStyle(fontWeight: FontWeight.w600, color: AppColors.darkText, height: 1.5),
//                               textAlign: TextAlign.right),
//                         ),

//                         // نص للعرض (الأصلي أو التفريغ إن تحب)
//                         Container(
//                           width: double.infinity,
//                           padding: const EdgeInsets.all(16),
//                           margin: const EdgeInsets.only(bottom: 16),
//                           decoration: BoxDecoration(
//                             color: AppColors.transparentCardBackground,
//                             borderRadius: BorderRadius.circular(12),
//                             border: Border.all(color: Colors.grey.shade300),
//                           ),
//                           child: Text(
//                             hadith.text.isNotEmpty ? hadith.text : hadith.originalText,
//                             style: const TextStyle(fontSize: 18, color: AppColors.darkText, height: 1.5),
//                             textAlign: TextAlign.right,
//                           ),
//                         ),

//                         TranscriptionBox(hadith: hadith),
//                       ],
//                     ),
//                   ),
//                   bottomNavigationBar: Column(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       RecordingControls(
//                         isRecording: vm.isRecording,
//                         isPlaying: vm.isPlayingHadith || vm.isPlayingRecorded,
//                         duration: vm.duration,
//                         audioAmplitudes: vm.audioAmplitudes,
//                       ),
//                       BottomNavBar(
//                         onListen: () => vm.playHadith(hadith),
//                         onStopListen: () => vm.stopHadith(),
//                         onStartRecording: () => vm.startRecording(),
//                         onStopRecording: () => vm.stopRecording(),
//                         onPlayRecorded: () => vm.playRecorded(),
//                         onStopPlayRecorded: () => vm.stopPlayRecorded(),
//                         onTranscribe: () => vm.transcribeAndCompare(hadith),
//                         isPlaying: vm.isPlayingHadith,
//                         isRecording: vm.isRecording,
//                         isPlayingRecorded: vm.isPlayingRecorded,
//                       ),
//                     ],
//                   ),
//                 );
//               },
//             ),
//           );
//         },
//       ),
//     );
//   }
// }
