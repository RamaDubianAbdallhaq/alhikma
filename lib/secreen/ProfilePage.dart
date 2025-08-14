// import 'package:flutter/material.dart';

// class ProfilePage extends StatelessWidget {
//   const ProfilePage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF7F7F7),
//       body: Directionality(
//         textDirection: TextDirection.rtl,
//         child: Column(
//           children: [
//             // Header Section (Blue part)
//             _buildHeader(),
//             // Menu Items List
//             Expanded(
//               child: ListView(
//                 padding: const EdgeInsets.only(top: 20),
//                 children: [
//                   _buildMenuItem(
//                     icon: Icons.notifications_none,
//                     text: 'الإشعارات',
//                     hasBadge: true,
//                   ),
//                   _buildMenuItem(
//                     icon: Icons.headphones,
//                     text: 'باقات التسميع',
//                     hasBadge: true,
//                   ),
//                   const Divider(indent: 20, endIndent: 20, height: 40),
//                   _buildMenuItem(
//                     icon: Icons.vpn_key_outlined,
//                     text: 'إعادة تعيين كلمة المرور',
//                   ),
//                   _buildMenuItem(icon: Icons.logout, text: 'تسجيل الخروج'),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // Widget for building the updated header section
//   Widget _buildHeader() {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
//       decoration: const BoxDecoration(
//         color: Color(0xFF00A9A9),
//         borderRadius: BorderRadius.only(
//           bottomLeft: Radius.circular(30),
//           bottomRight: Radius.circular(30),
//         ),
//       ),
//       child: Column(
//         crossAxisAlignment:
//             CrossAxisAlignment.center, // Center align for the header content
//         children: [
//           const CircleAvatar(
//             radius: 40,
//             backgroundColor: Colors.white,
//             child: Icon(Icons.person, size: 60, color: Color(0xFF00A9A9)),
//           ),
//           const SizedBox(height: 10),
//           const Text(
//             'مريم حسين',
//             style: TextStyle(
//               color: Colors.white,
//               fontSize: 24,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//           const Text(
//             '+936 95-1246456',
//             style: TextStyle(color: Colors.white70, fontSize: 16),
//           ),
//           const SizedBox(height: 20),
//           // Counters section
//           Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               _buildCounterIcon(
//                 // This is a placeholder for the feather/wheat icon. You would use a custom SVG here.
//                 icon: Icons.grass_outlined,
//                 count: '150',
//                 color: Colors.white,
//               ),
//               const SizedBox(width: 20),
//               // Separator line
//               Container(
//                 width: 1,
//                 height: 30,
//                 color: Colors.white.withOpacity(0.5),
//               ),
//               const SizedBox(width: 20),
//               _buildCounterIcon(
//                 //     Positioned(
//                 //   top: 172,
//                 //   left: 95,
//                 //   child: SizedBox(
//                 //     width: 200,
//                 //     height: 200,
//                 //     child: Image.asset(
//                 //       'assets/images/computer.gif',
//                 //       fit: BoxFit.contain,
//                 //     ),
//                 //   ),
//                 // ),
//                 icon: Icons.headphones,
//                 count: '80',
//                 color: Colors.white,
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }

//   // Helper widget for the counter display in the header
//   Widget _buildCounterIcon({
//     required IconData icon,
//     required String count,
//     required Color color,
//   }) {
//     return Row(
//       children: [
//         Icon(icon, color: color, size: 24),
//         const SizedBox(width: 5),
//         Text(
//           count,
//           style: TextStyle(
//             fontSize: 16,
//             fontWeight: FontWeight.bold,
//             color: color,
//           ),
//         ),
//       ],
//     );
//   }

//   // Widget for building a single menu item
//   Widget _buildMenuItem({
//     required IconData icon,
//     required String text,
//     bool hasBadge = false,
//   }) {
//     return ListTile(
//       leading: Icon(icon, color: Colors.grey[700]),
//       title: Text(
//         text,
//         style: const TextStyle(
//           fontSize: 18,
//           fontWeight: FontWeight.w500,
//           color: Colors.black87,
//         ),
//       ),
//       trailing:
//           hasBadge
//               ? Container(
//                 width: 10,
//                 height: 10,
//                 decoration: const BoxDecoration(
//                   color: Colors.red,
//                   shape: BoxShape.circle,
//                 ),
//               )
//               : null,
//       onTap: () {
//         // Add functionality here
//       },
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:alhikma/blocs/cubit_app/cubit.dart';
// import 'package:alhikma/blocs/cubit_app/statues.dart';
// import 'package:alhikma/network/cash_helper.dart';

// class ProfilePage extends StatelessWidget {
//   const ProfilePage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return BlocConsumer<LoginCubit, AppSates>(
//       listener: (context, state) {
//         if (state is LogoutSuccess) {
//           // You should handle the navigation to the login page here.
//           // Example: Navigator.of(context).pushNamedAndRemoveUntil('/login', (route) => false);
//         }
//       },
//       builder: (context, state) {
//         final cubit = LoginCubit.get(context);

//          return BlocConsumer<LoginCubit, AppSates>(
//           listener: (context, state) {
//             // TODO: implement listener
//           },
//           builder: (context, state) {
//             return Scaffold(
//               backgroundColor: const Color(0xFFF7F7F7),
//               body: Directionality(
//                 textDirection: TextDirection.rtl,
//                 child: Column(
//                   children: [
//                     // Header Section (Blue part)
//                     _buildHeader(cubit),
//                     // Menu Items List
//                     Expanded(
//                       child: ListView(
//                         padding: const EdgeInsets.only(top: 20),
//                         children: [
//                           _buildMenuItem(
//                             icon: Icons.notifications_none,
//                             text: 'الإشعارات',
//                             hasBadge: true,
//                           ),
//                           _buildMenuItem(
//                             icon: Icons.headphones,
//                             text: 'باقات التسميع',
//                             hasBadge: true,
//                           ),
//                           const Divider(indent: 20, endIndent: 20, height: 40),
//                           _buildMenuItem(
//                             icon: Icons.vpn_key_outlined,
//                             text: 'إعادة تعيين كلمة المرور',
//                           ),
//                           _buildMenuItem(
//                             icon: Icons.logout,
//                             text: 'تسجيل الخروج',
//                             onTap: () {
//                               cubit.logoutUser();
//                             },
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             );
//           },
//         );
//       },
//     );
//   }

//   Widget _buildHeader(LoginCubit cubit) {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
//       decoration: const BoxDecoration(
//         color: Color(0xFF00A9A9),
//         borderRadius: BorderRadius.only(
//           bottomLeft: Radius.circular(30),
//           bottomRight: Radius.circular(30),
//         ),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.center,
//         children: [
//           const CircleAvatar(
//             radius: 40,
//             backgroundColor: Colors.white,
//             child: Icon(Icons.person, size: 60, color: Color(0xFF00A9A9)),
//           ),
//           const SizedBox(height: 10),
//           Text(
//             cubit.username ?? 'ضيف',
//             style: const TextStyle(
//               color: Colors.white,
//               fontSize: 24,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//           const Text(
//             '+936 95-1246456',
//             style: TextStyle(color: Colors.white70, fontSize: 16),
//           ),
//           const SizedBox(height: 20),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               _buildCounterIcon(
//                 imagePath: 'assets/images/leaf.png',
//                 count: '150',
//               ),
//               const SizedBox(width: 20),
//               Container(
//                 width: 1,
//                 height: 30,
//                 color: Colors.white.withOpacity(0.5),
//               ),
//               const SizedBox(width: 20),
//               _buildCounterIcon(
//                 imagePath: 'assets/images/headphones.png',
//                 count: '80',
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildCounterIcon({required String imagePath, required String count}) {
//     return Row(
//       children: [
//         Image.asset(imagePath, width: 24, height: 24),
//         const SizedBox(width: 5),
//         Text(
//           count,
//           style: const TextStyle(
//             fontSize: 16,
//             fontWeight: FontWeight.bold,
//             color: Colors.white,
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildMenuItem({
//     required IconData icon,
//     required String text,
//     bool hasBadge = false,
//     VoidCallback? onTap,
//   }) {
//     return ListTile(
//       leading: Icon(icon, color: Colors.grey[700]),
//       title: Text(
//         text,
//         style: const TextStyle(
//           fontSize: 18,
//           fontWeight: FontWeight.w500,
//           color: Colors.black87,
//         ),
//       ),
//       trailing:
//           hasBadge
//               ? Container(
//                 width: 10,
//                 height: 10,
//                 decoration: const BoxDecoration(
//                   color: Colors.red,
//                   shape: BoxShape.circle,
//                 ),
//               )
//               : null,
//       onTap: onTap,
//     );
//   }
// }

import 'package:alhikma/auth/LoginPage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:alhikma/blocs/cubit_app/cubit.dart';
import 'package:alhikma/blocs/cubit_app/statues.dart';
import 'package:alhikma/network/cash_helper.dart';

// class ProfilePage extends StatelessWidget {
//   const ProfilePage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final cubit = LoginCubit.get(context);

//     return BlocConsumer<LoginCubit, AppSates>(
//       listener: (context, state) {
//         if (state is LogoutSuccess) {
//           Navigator.of(
//             context,
//           ).pushReplacement(MaterialPageRoute(builder: (_) => LoginPage()));
//         }
//       },
//       builder: (context, state) {
//         return Directionality(
//           textDirection: TextDirection.rtl,
//           child: Column(
//             children: [
//               _buildHeader(cubit),
//               Expanded(
//                 child: ListView(
//                   padding: const EdgeInsets.only(top: 20),
//                   children: [
//                     _buildMenuItem(
//                       icon: Icons.notifications_none,
//                       text: 'الإشعارات',
//                       hasBadge: true,
//                     ),
//                     _buildMenuItem(
//                       icon: Icons.headphones,
//                       text: 'باقات التسميع',
//                       hasBadge: true,
//                     ),
//                     const Divider(indent: 20, endIndent: 20, height: 40),
//                     _buildMenuItem(
//                       icon: Icons.vpn_key_outlined,
//                       text: 'إعادة تعيين كلمة المرور',
//                     ),
//                     _buildMenuItem(
//                       icon: Icons.logout,
//                       text: 'تسجيل الخروج',
//                       onTap: () {
//                         cubit.logoutUser();
//                         Navigator.pop(context); // غلق الـ Drawer
//                       },
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
// }

// // class ProfilePage extends StatelessWidget {
// //   const ProfilePage({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     final cubit = LoginCubit.get(context);
// //     return BlocConsumer<LoginCubit, AppSates>(
// //       listener: (context, state) {
// //         if (state is LogoutSuccess) {}
// //       },
// //       builder: (context, state) {
// //         return Scaffold(

// //           body: Directionality(
// //             textDirection: TextDirection.rtl,
// //             child: Column(
// //               children: [
// //                 // Header Section (Blue part)
// //                 _buildHeader(cubit),
// //                 // Menu Items List
// //                 Expanded(
// //                   child: ListView(
// //                     padding: const EdgeInsets.only(top: 20),
// //                     children: [
// //                       _buildMenuItem(
// //                         icon: Icons.notifications_none,
// //                         text: 'الإشعارات',
// //                         hasBadge: true,
// //                       ),
// //                       _buildMenuItem(
// //                         icon: Icons.headphones,
// //                         text: 'باقات التسميع',
// //                         hasBadge: true,
// //                       ),
// //                       const Divider(indent: 20, endIndent: 20, height: 40),
// //                       _buildMenuItem(
// //                         icon: Icons.vpn_key_outlined,
// //                         text: 'إعادة تعيين كلمة المرور',
// //                       ),
// //                       _buildMenuItem(
// //                         icon: Icons.logout,
// //                         text: 'تسجيل الخروج',
// //                         onTap: () {
// //                           cubit.logoutUser();
// //                           // بعد تسجيل الخروج، أغلق الدرج الجانبي
// //                           Navigator.pop(context);
// //                         },
// //                       ),
// //                     ],
// //                   ),
// //                 ),
// //               ],
// //             ),
// //           ),
// //         );
// //       },
// //     );
// //   }

// Widget _buildHeader(LoginCubit cubit) {
//   return Container(
//     width: double.infinity,
//     padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
//     decoration: const BoxDecoration(
//       color: Color(0xFF00A9A9),
//       borderRadius: BorderRadius.only(
//         bottomLeft: Radius.circular(30),
//         bottomRight: Radius.circular(30),
//       ),
//     ),
//     child: Column(
//       crossAxisAlignment: CrossAxisAlignment.center,
//       children: [
//         const CircleAvatar(
//           radius: 40,
//           backgroundColor: Colors.white,
//           child: Icon(Icons.person, size: 60, color: Color(0xFF00A9A9)),
//         ),
//         const SizedBox(height: 10),
//         // Text(
//         //   cubit.username ?? 'ضيف',
//         //   style: const TextStyle(
//         //     color: Colors.white,
//         //     fontSize: 24,
//         //     fontWeight: FontWeight.bold,
//         //   ),
//         // ),
//         const Text(
//           '+936 95-1246456',
//           style: TextStyle(color: Colors.white70, fontSize: 16),
//         ),
//         const SizedBox(height: 20),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             _buildCounterIcon(
//               imagePath: 'assets/images/headphones.png',
//               count: '150',
//             ),
//             const SizedBox(width: 20),
//             Container(
//               width: 1,
//               height: 30,
//               color: Colors.white.withOpacity(0.5),
//             ),
//             const SizedBox(width: 20),
//             _buildCounterIcon(
//               imagePath: 'assets/images/headphones.png',
//               count: '80',
//             ),
//           ],
//         ),
//       ],
//     ),
//   );
// }

// Widget _buildCounterIcon({required String imagePath, required String count}) {
//   return Row(
//     children: [
//       Image.asset(imagePath, width: 24, height: 24),
//       const SizedBox(width: 5),
//       Text(
//         count,
//         style: const TextStyle(
//           fontSize: 16,
//           fontWeight: FontWeight.bold,
//           color: Colors.white,
//         ),
//       ),
//     ],
//   );
// }

// Widget _buildMenuItem({
//   required IconData icon,
//   required String text,
//   bool hasBadge = false,
//   VoidCallback? onTap,
// }) {
//   return ListTile(
//     leading: Icon(icon, color: Colors.grey[700]),
//     title: Text(
//       text,
//       style: const TextStyle(
//         fontSize: 18,
//         fontWeight: FontWeight.w500,
//         color: Colors.black87,
//       ),
//     ),
//     trailing:
//         hasBadge
//             ? Container(
//               width: 10,
//               height: 10,
//               decoration: const BoxDecoration(
//                 color: Colors.red,
//                 shape: BoxShape.circle,
//               ),
//             )
//             : null,
//     onTap: onTap,
//   );
// }

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = LoginCubit.get(context);

    return BlocConsumer<LoginCubit, AppSates>(
      listener: (context, state) {
        if (state is LogoutSuccess) {
          Navigator.of(
            context,
          ).pushReplacement(MaterialPageRoute(builder: (_) => LoginPage()));
        }
      },
      builder: (context, state) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: Column(
            children: [
              _buildHeader(cubit),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.only(top: 20),
                  children: [
                    _buildMenuItem(
                      icon: Icons.notifications_none,
                      text: 'الإشعارات',
                      hasBadge: true,
                    ),
                    _buildMenuItem(
                      icon: Icons.headphones,
                      text: 'باقات التسميع',
                      hasBadge: true,
                    ),
                    const Divider(indent: 20, endIndent: 20, height: 40),
                    _buildMenuItem(
                      icon: Icons.vpn_key_outlined,
                      text: 'إعادة تعيين كلمة المرور',
                    ),
                    _buildMenuItem(
                      icon: Icons.logout,
                      text: 'تسجيل الخروج',
                      onTap: () {
                        cubit.logoutUser();
                        Navigator.pop(context); // غلق Drawer بعد Logout
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildHeader(LoginCubit cubit) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
      decoration: const BoxDecoration(
        color: Color(0xFF00A9A9),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const CircleAvatar(
            radius: 40,
            backgroundColor: Colors.white,
            child: Icon(Icons.person, size: 60, color: Color(0xFF00A9A9)),
          ),
          const SizedBox(height: 10),
          Text(
            cubit.username ?? 'ضيف',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Text(
            '+936 95-1246456',
            style: TextStyle(color: Colors.white70, fontSize: 16),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildCounterIcon(
                // imagePath: 'assets/images/headphones.png',
                count: '150',
              ),
              const SizedBox(width: 20),
              Container(
                width: 1,
                height: 30,
                color: Colors.white.withOpacity(0.5),
              ),
              const SizedBox(width: 20),
              _buildCounterIcon(
                // imagePath: 'assets/images/headphones.png',
                count: '80',
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCounterIcon({
    // required String imagePath,
    required String count,
  }) {
    return Row(
      children: [
        // Image.asset(imagePath, width: 24, height: 24),
        const SizedBox(width: 5),
        Text(
          count,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ],
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String text,
    bool hasBadge = false,
    VoidCallback? onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: Colors.grey[700]),
      title: Text(
        text,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w500,
          color: Colors.black87,
        ),
      ),
      trailing:
          hasBadge
              ? Container(
                width: 10,
                height: 10,
                decoration: const BoxDecoration(
                  color: Colors.red,
                  shape: BoxShape.circle,
                ),
              )
              : null,
      onTap: onTap,
    );
  }
}
