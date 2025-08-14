// import 'package:flutter/material.dart';
// import 'package:alhikma/Models/book_model.dart';
// import '../config/AppColors.dart'; // لو عندك ملف ألوان مثل الكود الأول

// class Hadithlistpageser extends StatelessWidget {
//   final BookModel book;

//   const Hadithlistpageser({super.key, required this.book});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.background, // لون الخلفية من ملف الألوان
//       appBar: AppBar(
//         backgroundColor: AppColors.primary,
//         title: Text(
//           book.title,
//           style: const TextStyle(
//             color: Colors.white,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         centerTitle: true,
//         elevation: 0,
//       ),
//       body:
//           book.hadiths.isEmpty
//               ? const Center(
//                 child: Text(
//                   "لا يوجد أحاديث متاحة",
//                   style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
//                 ),
//               )
//               : ListView.builder(
//                 padding: const EdgeInsets.all(16),
//                 itemCount: book.hadiths.length,
//                 itemBuilder: (context, index) {
//                   final hadith = book.hadiths[index];
//                   return Padding(
//                     padding: const EdgeInsets.only(bottom: 12),
//                     child: Container(
//                       padding: const EdgeInsets.all(16),
//                       decoration: BoxDecoration(
//                         color: AppColors.cardBackground,
//                         borderRadius: BorderRadius.circular(12),
//                         boxShadow: [
//                           BoxShadow(
//                             color: Colors.grey.withOpacity(0.15),
//                             blurRadius: 6,
//                             offset: const Offset(0, 3),
//                           ),
//                         ],
//                       ),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           // العنوان
//                           Text(
//                             "الحديث ${index + 1} - ${hadith.title}",
//                             style: TextStyle(
//                               fontWeight: FontWeight.bold,
//                               fontSize: 18,
//                               color: AppColors.text,
//                             ),
//                           ),
//                           const SizedBox(height: 8),

//                           // النص
//                           Text(
//                             hadith.content,
//                             style: TextStyle(
//                               fontSize: 16,
//                               height: 1.6,
//                               color: AppColors.text.withOpacity(0.9),
//                             ),
//                             textAlign: TextAlign.justify,
//                           ),
//                           const SizedBox(height: 10),

//                           // الراوي
//                           Text(
//                             "الراوي: ${hadith.raawi}",
//                             style: const TextStyle(
//                               color: Colors.grey,
//                               fontSize: 14,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   );
//                 },
//               ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:alhikma/Models/book_model.dart';
import '../config/AppColors.dart';
import 'hadith_screen.dart';
import '../models/hadith.dart';

class Hadithlistpageser extends StatelessWidget {
  final BookModel book;

  const Hadithlistpageser({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title: Text(
          book.title,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body:
          book.hadiths.isEmpty
              ? const Center(
                child: Text(
                  "لا يوجد أحاديث متاحة",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                ),
              )
              : ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: book.hadiths.length,
                itemBuilder: (context, index) {
                  final hadithModel = book.hadiths[index];

                  // تحويل HadithModel إلى Hadith المستخدم في UI
                  final hadith = Hadith(
                    id: hadithModel.id.toString(),
                    title: hadithModel.title,
                    text: '', // نص فارغ أو يمكنك وضع نفس المحتوى
                    originalText: hadithModel.content,
                    audioAssetPath: '', // ضع مسار الصوت إن وجد
                  );

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12.0),
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => HadithScreen(hadith: hadith),
                          ),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          vertical: 20,
                          horizontal: 16,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.cardBackground,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.2),
                              blurRadius: 5,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Text(
                          'الحديث ${index + 1} - ${hadith.title}',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                            color: AppColors.text,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
    );
  }
}
