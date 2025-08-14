import 'package:alhikma/Models/book_model.dart';
import 'package:alhikma/auth/LoginPage.dart';
import 'package:alhikma/auth/SignScreen.dart';
import 'package:alhikma/auth/register.dart';
import 'package:alhikma/blocs/bloc_observer.dart';
import 'package:alhikma/blocs/book/book_cubit.dart';
import 'package:alhikma/blocs/cubit_app/cubit.dart';
import 'package:alhikma/blocs/password_visibility/password_visibility_cubit.dart';
import 'package:alhikma/network/cash_helper.dart';
import 'package:alhikma/network/dio_helper.dart';
import 'package:alhikma/network/end_point.dart';
import 'package:alhikma/repositories/bookreposetry.dart';
import 'package:alhikma/secreen/CoursesPage.dart';
import 'package:alhikma/secreen/OfferPageUI.dart';
import 'package:alhikma/secreen/ProfilePage.dart';
import 'package:alhikma/secreen/VoiceComparePage.dart';
import 'package:alhikma/secreen/hadith_screen.dart';
import 'package:alhikma/service/AudioService.dart';
import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:provider/provider.dart';
import 'viewmodels/compare_view_model.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  WidgetsFlutterBinding.ensureInitialized();

  // 1. تهيئة SharedPreferences
  await CachHelper.init();

  // 2. استرجاع التوكنات المحفوظة
  String? savedToken = CachHelper.getData(key: 'token');
  String? savedRefreshToken = CachHelper.getData(key: 'refresh_token');

  if (savedToken != null) {
    setToken(savedToken);
  }
  if (savedRefreshToken != null) {
    setRefreshToken(savedRefreshToken);
  }

  Bloc.observer = MyBlocObserver();
  DioHelper.init();

  await AudioService.init();

  //   WidgetsFlutterBinding.ensureInitialized();
  // await Hive.initFlutter();

  // Hive.registerAdapter(BookModelAdapter());
  // Hive.registerAdapter(HadithModelAdapter());

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (BuildContext context) => LoginCubit()),
        BlocProvider(
          create: (BuildContext context) => PasswordVisibilityCubit(),
        ),
        BlocProvider(create: (BuildContext context) => BookCubit()),
      ],

      child: ChangeNotifierProvider(
        create: (_) => CompareViewModel(),
        child: MaterialApp(
          debugShowCheckedModeBanner: false,

           home: LoginPage(),
          // home: HadithScreen(),
          //// home: HadithScreen(),
          /// // home: HadithScreen(),
          // home: HadithScreen(),
          // home: ProfilePage(),
          // home: OfferPageUI(),
          // home: SignUpScreen(),
          //  home: CoursesPage(),
        ),
      ),
    );
  }
}

// // قم بتعريف MyBlocObserver هنا أو استوردها من ملفها الخاص
// class MyBlocObserver extends BlocObserver {
//   @override
//   void onTransition(Bloc bloc, Transition transition) {
//     super.onTransition(bloc, transition);
//     print('${bloc.runtimeType} -> $transition');
//   }
// }

// // دالة لتحديد التوكن
// void setToken(String token) {
//   // قم بتطبيق منطق حفظ التوكن هنا
//   print("Token set: $token");
// }

// // دالة لتحديد الـ Refresh Token
// void setRefreshToken(String refreshToken) {
//   // قم بتطبيق منطق حفظ الـ Refresh Token هنا
//   print("Refresh Token set: $refreshToken");
// }

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();

//   // تهيئة SharedPreferences و Hive
//   await CachHelper.init();
//   await Hive.initFlutter();

//   // تسجيل Hive Adapters
//   Hive.registerAdapter(BookModelAdapter());
//   Hive.registerAdapter(HadithModelAdapter());

//   // استرجاع التوكنات المحفوظة
//   String? savedToken = CachHelper.getData(key: 'token');
//   String? savedRefreshToken = CachHelper.getData(key: 'refresh_token');

//   if (savedToken != null) {
//     setToken(savedToken);
//   }
//   if (savedRefreshToken != null) {
//     setRefreshToken(savedRefreshToken);
//   }

//   Bloc.observer = MyBlocObserver();
//   DioHelper.init(); // تأكد من أن DioHelper موجود ومُعَّد بشكل صحيح
//   // await AudioService.init(); // إذا كان هذا السطر يسبب مشاكل، قم بتعليقه مؤقتًا

//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     // إنشاء مثيل لـ BookRepository
//     final BookService bookService = BookService(Dio()); // استخدم Dio
//     final BookRepository bookRepository = BookRepository(bookService: bookService);

//     return MultiBlocProvider(
//       providers: [
//         BlocProvider(create: (BuildContext context) => LoginCubit()),
//         BlocProvider(
//           create: (BuildContext context) => PasswordVisibilityCubit(),
//         ),
//         BlocProvider(
//           // هنا يتم تمرير BookRepository
//           create: (BuildContext context) => BookCubit(bookRepository: bookRepository),
//         ),
//       ],
//       child: ChangeNotifierProvider(
//         create: (_) => CompareViewModel(),
//         child: MaterialApp(
//           debugShowCheckedModeBanner: false,
//           home: LoginPage(),
//         ),
//       ),
//     );
//   }
// }
