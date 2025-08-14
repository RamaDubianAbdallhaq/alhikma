// // lib/screen/hadith_list_page.dart
// import 'package:alhikma/config/AppColors.dart';
// import 'package:alhikma/secreen/hadith_details_page.dart';
// import 'package:flutter/material.dart';


// class HadithListPage extends StatelessWidget {
//   const HadithListPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.background,
//       appBar: AppBar(
//         backgroundColor: AppColors.primary,
//         title: const Text(
//           'الأربعون النووية',
//           style: TextStyle(
//             color: Colors.white,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         centerTitle: true,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back, color: Colors.white),
//           onPressed: () {
//             Navigator.pop(context);
//           },
//         ),
//       ),
//       body: ListView.builder(
//         padding: const EdgeInsets.all(16.0),
//         itemCount: 40,
//         itemBuilder: (context, index) {
//           final hadithNumber = index + 1;
//           return Padding(
//             padding: const EdgeInsets.only(bottom: 12.0),
//             child: _buildHadithListItem(
//               context,
//               hadithNumber: hadithNumber,
//             ),
//           );
//         },
//       ),
//     );
//   }

//   Widget _buildHadithListItem(BuildContext context, {required int hadithNumber}) {
//     return GestureDetector(
//       onTap: () {
//         // الانتقال إلى واجهة تفاصيل الحديث
//         Navigator.push(
//           context,
//           MaterialPageRoute(
//             builder: (context) => HadithDetailsPage(hadithNumber: hadithNumber),
//           ),
//         );
//       },
//       child: Container(
//         width: double.infinity,
//         padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 20.0),
//         decoration: BoxDecoration(
//           color: AppColors.cardBackground,
//           borderRadius: BorderRadius.circular(12.0),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.grey.withOpacity(0.2),
//               spreadRadius: 2,
//               blurRadius: 5,
//               offset: const Offset(0, 3),
//             ),
//           ],
//         ),
//         child: Text(
//           'الحديث $hadithNumber',
//           style: TextStyle(
//             fontSize: 18,
//             fontWeight: FontWeight.bold,
//             color: AppColors.text,
//           ),
//           textAlign: TextAlign.center,
//         ),
//       ),
//     );
//   }
// }



import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/hadith.dart';
import 'hadith_screen.dart';
import '../config/AppColors.dart';

class HadithListPage extends StatefulWidget {
  const HadithListPage({super.key});

  @override
  State<HadithListPage> createState() => _HadithListPageState();
}

class _HadithListPageState extends State<HadithListPage> {
  List<Hadith> hadiths = [];

  @override
  void initState() {
    super.initState();
    loadHadiths();
  }

  Future<void> loadHadiths() async {
    final data = await rootBundle.loadString('assets/hadiths.json');
    final List<dynamic> jsonList = jsonDecode(data);
    setState(() {
      hadiths = jsonList.map((e) => Hadith(
        id: e['id'].toString(),
        title: e['title'],
        audioAssetPath: e['audioAssetPath'],
        originalText: e['originalText'],
        text: '',
      )).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title: const Text('الأربعون النووية', style: TextStyle(color: Colors.white)),
      ),
      body: hadiths.isEmpty
        ? const Center(child: CircularProgressIndicator())
        : ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: hadiths.length,
            itemBuilder: (context, index) {
              final hadith = hadiths[index];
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
                    padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
                    decoration: BoxDecoration(
                      color: AppColors.cardBackground,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.2), blurRadius: 5, offset: const Offset(0, 3))],
                    ),
                    child: Text(
                      'الحديث ${hadith.id}',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: AppColors.text),
                    ),
                  ),
                ),
              );
            },
          ),
    );
  }
}
