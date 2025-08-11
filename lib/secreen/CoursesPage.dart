// import 'package:flutter/material.dart';

// class CoursesPage extends StatelessWidget {
//   const CoursesPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     // Define the colors based on the provided image
//     const Color kAppBarColor = Color(0xFF4CADA7);
//     const Color kBackgroundColor = Color(0xFFF9F7FA);
//     const Color kCardColor = Color(0xFFF1FAFB);
//     const Color kTextColor = Color(0xFF2A8B8F);
//     const Color kNotificationBadgeColor = Color(0xFFEE6A6A);

//     return Scaffold(
//       backgroundColor: kBackgroundColor,
//       appBar: AppBar(
//         backgroundColor: kAppBarColor,
//         title: const Text(
//           'المقررات',
//           style: TextStyle(
//             color: Colors.white,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         centerTitle: true,
//         actions: [
//           Stack(
//             children: [
//               IconButton(
//                 icon: const Icon(
//                   Icons.person_outline,
//                   color: Colors.white,
//                   size: 30,
//                 ),
//                 onPressed: () {
//                   // Handle user icon tap
//                 },
//               ),
//               Positioned(
//                 right: 8,
//                 top: 8,
//                 child: Container(
//                   padding: const EdgeInsets.all(2),
//                   decoration: BoxDecoration(
//                     color: kNotificationBadgeColor,
//                     borderRadius: BorderRadius.circular(6),
//                   ),
//                   constraints: const BoxConstraints(
//                     minWidth: 12,
//                     minHeight: 12,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//       body: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24.0),
//         child: Column(
//           children: [
//             // First Card
//             buildCourseCard(
//               context,
//               number: '40',
//               title: 'الأربعون\nالنووية',
//               cardColor: kCardColor,
//               textColor: kTextColor,
//             ),
//             const SizedBox(height: 24),
//             // Second Card
//             buildCourseCard(
//               context,
//               number: '75',
//               title: 'جوامع\nالإسلام',
//               cardColor: kCardColor,
//               textColor: kTextColor,
//             ),
//             const SizedBox(height: 24),
//             // Third Card (Coming Soon)
//             buildComingSoonCard(
//               context,
//               cardColor: kCardColor,
//               textColor: kTextColor,
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget buildCourseCard(
//     BuildContext context, {
//     required String number,
//     required String title,
//     required Color cardColor,
//     required Color textColor,
//   }) {
//     return Expanded(
//       child: Container(
//         width: double.infinity,
//         decoration: BoxDecoration(
//           color: cardColor,
//           borderRadius: BorderRadius.circular(16.0),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.grey.withOpacity(0.2),
//               spreadRadius: 2,
//               blurRadius: 5,
//               offset: const Offset(0, 3),
//             ),
//           ],
//         ),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Text(
//               number,
//               style: TextStyle(
//                 fontSize: 50,
//                 fontWeight: FontWeight.w300,
//                 color: textColor,
//               ),
//             ),
//             Text(
//               title,
//               textAlign: TextAlign.center,
//               style: TextStyle(
//                 fontSize: 20,
//                 fontWeight: FontWeight.bold,
//                 color: textColor,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget buildComingSoonCard(
//     BuildContext context, {
//     required Color cardColor,
//     required Color textColor,
//   }) {
//     return Expanded(
//       child: Container(
//         width: double.infinity,
//         decoration: BoxDecoration(
//           color: cardColor,
//           borderRadius: BorderRadius.circular(16.0),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.grey.withOpacity(0.2),
//               spreadRadius: 2,
//               blurRadius: 5,
//               offset: const Offset(0, 3),
//             ),
//           ],
//         ),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(
//               Icons.access_time, // A clock icon to represent 'coming soon'
//               size: 50,
//               color: textColor,
//             ),
//             const SizedBox(height: 8),
//             Text(
//               'قريباً',
//               textAlign: TextAlign.center,
//               style: TextStyle(
//                 fontSize: 20,
//                 fontWeight: FontWeight.bold,
//                 color: textColor,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }


// lib/screen/courses_page.dart
import 'package:alhikma/config/AppColors.dart';
import 'package:alhikma/secreen/HadithListPage.dart';
import 'package:flutter/material.dart';


class CoursesPage extends StatelessWidget {
  const CoursesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title: const Text(
          'المقررات',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          Stack(
            children: [
              IconButton(
                icon: const Icon(
                  Icons.person_outline,
                  color: Colors.white,
                  size: 30,
                ),
                onPressed: () {
                  // TODO: Handle user profile action
                },
              ),
              Positioned(
                right: 8,
                top: 8,
                child: Container(
                  padding: const EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    color: AppColors.notificationBadge,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  constraints: const BoxConstraints(
                    minWidth: 12,
                    minHeight: 12,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24.0),
        child: Column(
          children: [
            // First Card: الأربعون النووية
            Expanded(
              child: GestureDetector(
                onTap: () {
                  // الانتقال إلى واجهة قائمة الأحاديث
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const HadithListPage(),
                    ),
                  );
                },
                child: _buildCourseCard(
                  number: '40',
                  title: 'الأربعون\nالنووية',
                ),
              ),
            ),
            const SizedBox(height: 24),
            // Second Card: جوامع الإسلام
            Expanded(
              child: _buildCourseCard(
                number: '75',
                title: 'جوامع\nالإسلام',
              ),
            ),
            const SizedBox(height: 24),
            // Third Card: قريباً
            Expanded(
              child: _buildComingSoonCard(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCourseCard({required String number, required String title}) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(16.0),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            number,
            style: TextStyle(
              fontSize: 50,
              fontWeight: FontWeight.w300,
              color: AppColors.text,
            ),
          ),
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.text,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildComingSoonCard() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(16.0),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.access_time,
            size: 50,
            color: AppColors.text,
          ),
          const SizedBox(height: 8),
          Text(
            'قريباً',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.text,
            ),
          ),
        ],
      ),
    );
  }
}