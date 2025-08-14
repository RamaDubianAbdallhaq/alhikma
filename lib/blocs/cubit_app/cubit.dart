// import 'package:alhikma/Models/LoginModel.dart';
// import 'package:alhikma/Models/registerModel.dart';
// import 'package:alhikma/blocs/cubit_app/statues.dart';
// import 'package:alhikma/network/cash_helper.dart';
// import 'package:alhikma/network/dio_helper.dart';
// import 'package:alhikma/network/end_point.dart';
// import 'package:dio/dio.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';

// class LoginCubit extends Cubit<AppSates> {
//   LoginCubit() : super(AppInitialState());

//   static LoginCubit get(context) => BlocProvider.of(context);

//   String? username;

//   void registerUser(registerModel register) async {
//     emit(LoadingState());

//     try {
//       final response = await DioHelper.postData(
//         url: 'auth/register',
//         data: register.toMap(),
//       );

//       print("✅ تم إضافة : ${response.data}");
//       emit(registerSuccess());
//     } catch (e) {
//       if (e is DioException) {
//         print("❌ فشل الإضافة: ${e.response?.data}");
//       }
//       emit(registerError("فشل في إنشاء مستخدم "));
//     }
//   }

//   void loginUser(LoginModel loginModel) async {
//   emit(LoadingState());

//   try {
//     DioHelper.dio.options.headers['Authorization'] = '';

//     final response = await DioHelper.dio.post(
//       'auth/login',
//       data: loginModel.toMap(),
//     );

//     final responseData = response.data;

//     final String token = responseData['access_token'] ?? '';
//     final String refreshToken = responseData['refresh_token'] ?? '';

//     final String fetchedUsername = responseData['user']['name'] ?? 'ضيف';

//     // خزّن بالتوكن
//     await CachHelper.saveData(key: 'token', value: token);
//     await CachHelper.saveData(key: 'refresh_token', value: refreshToken);

//     // خزّن باليوزرنيم
//     await CachHelper.saveData(key: 'username', value: fetchedUsername);

//     // حدّث المتغيّر داخل الكيوبت
//     username = fetchedUsername;

//     setToken(token);
//     setRefreshToken(refreshToken);

//     emit(LoginSuccess(token));

//   } catch (error) {
//     emit(LoginError("فشل تسجيل الدخول. تأكد من اسم المستخدم أو كلمة المرور."));
//   }
// }

// void loadUsername() {
//   username = CachHelper.getData(key: 'username') ?? 'ضيف';
//   emit(AppInitialState()); // أو أي State بسيط لتحديث الـ UI
// }

//   // void loginUser(LoginModel loginModel) async {
//   //   emit(LoadingState());

//   //   try {
//   //     // إلغاء التوكن مؤقتًا لتجنب refresh interceptor أثناء login
//   //     DioHelper.dio.options.headers['Authorization'] = '';

//   //     final response = await DioHelper.dio.post(
//   //       'auth/login',
//   //       data: loginModel.toMap(),
//   //     );

//   //     final responseData = response.data;

//   //     final String token = responseData['access_token'] ?? '';
//   //     final String refreshToken = responseData['refresh_token'] ?? '';

//   //     final String fetchedUsername = responseData['user']['name'] ?? 'ضيف';
//   //     await CachHelper.saveData(key: 'token', value: token);
//   //     await CachHelper.saveData(key: 'refresh_token', value: refreshToken);

//   //     await CachHelper.saveData(key: 'username', value: fetchedUsername);

//   //     setToken(token);
//   //     setRefreshToken(refreshToken);

//   //     emit(LoginSuccess(token));
//   //   } catch (error) {
//   //     emit(
//   //       LoginError("فشل تسجيل الدخول. تأكد من اسم المستخدم أو كلمة المرور."),
//   //     );
//   //   }
//   // }

//   void logoutUser() async {
//     // Clear all cached data related to the user
//     await CachHelper.removeData(key: 'token');
//     await CachHelper.removeData(key: 'refresh_token');
//     await CachHelper.removeData(key: 'username');

//     // Reset the global variables and the cubit state
//     setToken('');
//     setRefreshToken('');
//     // username = null;

//     emit(LogoutSuccess());
//   }

// }

import 'package:alhikma/Models/LoginModel.dart';
import 'package:alhikma/Models/registerModel.dart';
import 'package:alhikma/blocs/cubit_app/statues.dart';
import 'package:alhikma/network/cash_helper.dart';
import 'package:alhikma/network/dio_helper.dart';
import 'package:alhikma/network/end_point.dart';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginCubit extends Cubit<AppSates> {
  LoginCubit() : super(AppInitialState());

  static LoginCubit get(context) => BlocProvider.of(context);

  String? username;

  void registerUser(registerModel register) async {
    emit(LoadingState());

    try {
      final response = await DioHelper.postData(
        url: 'auth/register',
        data: register.toMap(),
      );

      print("✅ تم إضافة : ${response.data}");
      emit(registerSuccess());
    } catch (e) {
      if (e is DioException) {
        print("❌ فشل الإضافة: ${e.response?.data}");
      }
      emit(registerError("فشل في إنشاء مستخدم "));
    }
  }

  // تم تحديث هذه الدالة
  void loginUser(LoginModel loginModel) async {
    emit(LoadingState());

    try {
      // DioHelper.dio.options.headers['Authorization'] = '';
      final response = await DioHelper.postData(
        url: 'auth/login',
        data: loginModel.toMap(),
      );

      print("RESPONSE DATA => ${response.data}");

      final responseData = response.data;

      final String token = responseData['access_token'] ?? '';
      final String refreshToken = responseData['refresh_token'] ?? '';

      final String fetchedUsername = loginModel.username;

      // خزّن بالتوكن
      await CachHelper.saveData(key: 'token', value: token);
      await CachHelper.saveData(key: 'refresh_token', value: refreshToken);

      // خزّن باليوزرنيم
      await CachHelper.saveData(key: 'username', value: fetchedUsername);

      // حدّث المتغيّر داخل الكيوبت
      username = fetchedUsername;

      setToken(token);
      setRefreshToken(refreshToken);

      emit(LoginSuccess(token));
    } catch (e) {
      print("❌ خطأ أثناء تسجيل الدخول: $e");
      // تم تغيير طريقة معالجة الخطأ هنا
      if (e is DioException) {
        print("❌ Dio error details: ${e.response?.data}");
        String message = "فشل تسجيل الدخول. تحقق من البيانات.";
        if (e.response?.data != null) {
          if (e.response!.data is Map && e.response!.data['message'] != null) {
            message = e.response!.data['message'];
          } else {
            message = e.response!.data.toString();
          }
        }
        emit(LoginError(message));
      } else {
        emit(LoginError("فشل تسجيل الدخول. حدث خطأ غير متوقع."));
      }
    }
  }

  void loadUsername() async {
    username = CachHelper.getData(key: 'username') ?? 'ضيف';
    emit(AppInitialState()); // أو أي State بسيط لتحديث الـ UI
  }

  void logoutUser() async {
    // Clear all cached data related to the user
    await CachHelper.removeData(key: 'token');
    await CachHelper.removeData(key: 'refresh_token');
    await CachHelper.removeData(key: 'username');

    // Reset the global variables and the cubit state
    setToken('');
    setRefreshToken('');
    // username = null;

    emit(LogoutSuccess());
  }
}
