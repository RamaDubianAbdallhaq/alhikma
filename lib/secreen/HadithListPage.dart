// lib/screen/hadith_list_page.dart
import 'package:alhikma/config/AppColors.dart';
import 'package:alhikma/secreen/hadith_details_page.dart';
import 'package:flutter/material.dart';


class HadithListPage extends StatelessWidget {
  const HadithListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title: const Text(
          'الأربعون النووية',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: 40,
        itemBuilder: (context, index) {
          final hadithNumber = index + 1;
          return Padding(
            padding: const EdgeInsets.only(bottom: 12.0),
            child: _buildHadithListItem(
              context,
              hadithNumber: hadithNumber,
            ),
          );
        },
      ),
    );
  }

  Widget _buildHadithListItem(BuildContext context, {required int hadithNumber}) {
    return GestureDetector(
      onTap: () {
        // الانتقال إلى واجهة تفاصيل الحديث
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => HadithDetailsPage(hadithNumber: hadithNumber),
          ),
        );
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 20.0),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(12.0),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              spreadRadius: 2,
              blurRadius: 5,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Text(
          'الحديث $hadithNumber',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.text,
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}