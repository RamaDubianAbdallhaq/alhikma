// lib/screen/hadith_details_page.dart
import 'package:alhikma/config/AppColors.dart';
import 'package:flutter/material.dart';


class HadithDetailsPage extends StatelessWidget {
  final int hadithNumber;

  const HadithDetailsPage({super.key, required this.hadithNumber});

  @override
  Widget build(BuildContext context) {
    // هذه مجرد بيانات تجريبية. في تطبيق حقيقي، ستقوم بجلبها من مصدر بيانات.
    final hadithText = hadithNumber == 1
        ? 'قال: سمعت رسول الله ﷺ يقول: "إنما الأعمال بالنيات، وإنما لكل امرئ ما نوى، فمن كانت هجرته إلى الله ورسوله، فهجرته إلى الله ورسوله، ومن كانت هجرته لدنيا يصيبها أو امرأة ينكحها، فهجرته إلى ما هاجر إليه."'
        : 'نص الحديث رقم $hadithNumber...';
    final narrator = 'عن أمير المؤمنين أبي حفص عمر بن الخطاب';

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title: Text(
          'حديث ${hadithNumber == 1 ? 'النيات' : hadithNumber}',
          style: const TextStyle(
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
        actions: [
          IconButton(
            icon: const Icon(Icons.person_outline, color: Colors.white),
            onPressed: () {
              // TODO: Handle user profile action
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // زر "سماع"
            ElevatedButton.icon(
              onPressed: () {
                // الانتقال إلى الواجهة الرابعة
                _showTandemDialog(context);
              },
              icon: const Icon(Icons.headphones, color: AppColors.buttonText),
              label: const Text('سماع الحديث النبوي'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryButton,
                foregroundColor: AppColors.buttonText,
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 16),
            // النص العلوي
            Container(
              padding: const EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                color: AppColors.cardBackground,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                'تنـويـه\nقد يرد بهذا الحديث مفردات لها عدة قراءات يرجى الاستماع للحديث.',
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.darkText),
              ),
            ),
            const SizedBox(height: 16),
            // نص الراوي
            Text(
              narrator,
              textAlign: TextAlign.right,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppColors.text,
              ),
            ),
            const SizedBox(height: 16),
            // نص الحديث
            Container(
              padding: const EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                color: AppColors.cardBackground,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                hadithText,
                textAlign: TextAlign.right,
                style: TextStyle(
                  fontSize: 18,
                  height: 1.5,
                  color: AppColors.darkText,
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.arrow_back_ios), label: 'السابق'),
          BottomNavigationBarItem(icon: Icon(Icons.headphones), label: 'استماع'),
          BottomNavigationBarItem(icon: Icon(Icons.mic), label: 'تسجيل'),
          BottomNavigationBarItem(icon: Icon(Icons.arrow_forward_ios), label: 'التالي'),
        ],
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.lightText,
      ),
    );
  }
  
  // دالة لعرض الـ AlertDialog
  void _showTandemDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.0),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'تنويه',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                  color: AppColors.darkText,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'قد يرد بهذا الحديث مفردات لها عدة قراءات يرجى الاستماع للحديث.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.lightText,
                ),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pop(); // إغلاق الـ AlertDialog
                  // TODO: هنا يمكنك تشغيل تشغيل الصوت
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryButton,
                  foregroundColor: AppColors.buttonText,
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text('استماع'),
              ),
            ],
          ),
        );
      },
    );
  }
}