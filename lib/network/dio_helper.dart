import 'package:alhikma/network/cash_helper.dart';
import 'package:dio/dio.dart';

import 'end_point.dart';

// class DioHelper {
//   static late Dio dio;
//   static init() {
//     dio = Dio(BaseOptions(baseUrl: baseurl, receiveDataWhenStatusError: true));

//     dio.interceptors.add(
//       InterceptorsWrapper(
//         onRequest: (options, handler) {
//           // إذا كان هذا request login أو register، لا نضيف Authorization
//           if (!options.path.contains('/auth/login') &&
//               !options.path.contains('/auth/register')) {
//             final token = CachHelper.getData(key: 'token');
//             if (token != null) {
//               options.headers['Authorization'] = 'Bearer $token';
//             }
//           }
//           return handler.next(options);
//         },
//         onError: (DioError e, handler) async {
//           // هنا فقط نعمل refresh إذا كانت response 401 و token موجود
//           final refreshToken = CachHelper.getData(key: 'refresh_token');
//           if (e.response?.statusCode == 401 && refreshToken != null) {
//             // استدعاء /auth/refresh
//             try {
//               final res = await dio.post(
//                 '/auth/refresh',
//                 data: {'refresh_token': refreshToken},
//               );
//               final newToken = res.data['access_token'];
//               await CachHelper.saveData(key: 'token', value: newToken);

//               // إعادة محاولة request الأصلي
//               e.requestOptions.headers['Authorization'] = 'Bearer $newToken';
//               final cloneReq = await dio.fetch(e.requestOptions);
//               return handler.resolve(cloneReq);
//             } catch (_) {
//               return handler.reject(e);
//             }
//           }
//           return handler.next(e);
//         },
//       ),
//     );

//     // dio.interceptors.add(
//     //   InterceptorsWrapper(
//     //     onError: (DioException error, ErrorInterceptorHandler handler) async {
//     //       if (error.response?.statusCode == 401) {
//     //         print('🔄 Token expired. Trying to refresh...');

//     //         bool success = await refreshTokenFunction();

//     //         if (success) {
//     //           final RequestOptions requestOptions = error.requestOptions;

//     //           requestOptions.headers['Authorization'] = 'Bearer $token';

//     //           try {
//     //             final response = await dio.fetch(requestOptions);
//     //             return handler.resolve(response);
//     //           } catch (e) {
//     //             return handler.reject(error);
//     //           }
//     //         } else {
//     //           print('❌ Refresh token failed, logging out user.');

//     //           await CachHelper.removeData(key: 'token');
//     //           await CachHelper.removeData(key: 'refresh_token');

//     //           // مثال لتوجيه المستخدم - تحتاج معرف navigatorKey مهيأ
//     //           // navigatorKey.currentState?.pushNamedAndRemoveUntil('/login', (route) => false);

//     //           return handler.reject(error);
//     //         }
//     //       }

//     //       return handler.next(error);
//     //     },
//     //   ),
//     // );
//   }

//   static Future<Response> postData({required String url, dynamic data}) async {
//     dio.options.headers = {
//       'Accept': 'application/json',
//       'Content-Type': 'application/json',
//       'Authorization': 'Bearer $token',
//     };

//     return await dio.post(url, data: data);
//   }

//   static Future<Response> patchData({required String url, dynamic data}) async {
//     dio.options.headers = {
//       'Accept': 'application/json',
//       'Authorization': 'Bearer $token',
//     };
//     return await dio.patch(url, data: data);
//   }

//   static Future<Response> deleteData({required String url}) async {
//     dio.options.headers = {
//       'Accept': 'application/json',
//       'Authorization': 'Bearer $token',
//     };

//     return await dio.delete(url);
//   }

//   static Future<Response> getData({
//     required String url,
//     // required Map<String,dynamic> query,
//   }) async {
//     dio.options.headers = {
//       'Accept': 'application/json',
//       'Authorization': 'Bearer $token',
//     };
//     return await dio.get(url);
//   }

//   static Future<Response> getdo({
//     required String url,
//     // required Map<String,dynamic> query,
//   }) async {
//     return await dio.get(
//       url,
//       options: Options(responseType: ResponseType.stream),
//     );
//   }

//   ////////////////////////////////////////

//   static Future<bool> refreshTokenFunction() async {
//     try {
//       final response = await dio.post(
//         'auth/refresh',
//         data: {'refresh_token': refreshToken},
//         options: Options(
//           headers: {
//             'Accept': 'application/json',
//             'Authorization': 'Bearer $refreshToken',
//           },
//         ),
//       );

//       final newAccessToken = response.data['access_token'];
//       final newRefreshToken = response.data['refresh_token'];

//       setToken(newAccessToken);
//       setRefreshToken(newRefreshToken);

//       await CachHelper.saveData(key: 'token', value: newAccessToken);
//       await CachHelper.saveData(key: 'refresh_token', value: newRefreshToken);

//       return true;
//     } catch (e) {
//       print('Refresh token failed: $e');
//       return false;
//     }
//   }
// }

import 'package:alhikma/network/cash_helper.dart';
import 'package:dio/dio.dart';
import 'end_point.dart';

class DioHelper {
  static late Dio dio;

  static init() {
    dio = Dio(BaseOptions(baseUrl: baseurl, receiveDataWhenStatusError: true));

    dio.interceptors.add(
      InterceptorsWrapper(
        onError: (DioError error, ErrorInterceptorHandler handler) async {
          final token = await CachHelper.getData(key: 'token');
          final refreshToken = await CachHelper.getData(key: 'refresh_token');

          // إذا انتهت صلاحية التوكن
          if (error.response?.statusCode == 401 && refreshToken != null) {
            print('🔄 Token expired. Trying to refresh...');

            bool success = await refreshTokenFunction();

            if (success) {
              final newToken = await CachHelper.getData(key: 'token');

              // إعادة محاولة الطلب الأصلي مع التوكن الجديد
              final requestOptions = error.requestOptions;
              requestOptions.headers['Authorization'] = 'Bearer $newToken';

              try {
                final response = await dio.fetch(requestOptions);
                return handler.resolve(response);
              } catch (e) {
                return handler.reject(error);
              }
            } else {
              print('❌ Refresh token failed, logging out user.');

              await CachHelper.removeData(key: 'token');
              await CachHelper.removeData(key: 'refresh_token');

              // هنا يمكنك التوجيه لصفحة login إذا عندك navigatorKey
              // navigatorKey.currentState?.pushNamedAndRemoveUntil('/login', (route) => false);

              return handler.reject(error);
            }
          }

          return handler.next(error);
        },
      ),
    );
  }

  static Future<bool> refreshTokenFunction() async {
    try {
      final refreshToken = await CachHelper.getData(key: 'refresh_token');
      if (refreshToken == null) return false;

      final response = await dio.post(
        'auth/refresh',
        data: {'refresh_token': refreshToken},
        options: Options(headers: {'Authorization': 'Bearer $refreshToken'}),
      );

      final newAccessToken = response.data['access_token'];
      final newRefreshToken = response.data['refresh_token'];

      await CachHelper.saveData(key: 'token', value: newAccessToken);
      await CachHelper.saveData(key: 'refresh_token', value: newRefreshToken);

      print('✅ Token refreshed successfully');
      return true;
    } catch (e) {
      print('❌ Refresh token failed: $e');
      return false;
    }
  }

  // GET
  static Future<Response> getData({required String url}) async {
    final token = await CachHelper.getData(key: 'token');
    dio.options.headers = {
      'Accept': 'application/json',
      'Authorization': 'Bearer $token',
    };
    return await dio.get(url);
  }

  // POST
  static Future<Response> postData({required String url, dynamic data}) async {
    final token = await CachHelper.getData(key: 'token');
    dio.options.headers = {
      'Accept': 'application/json',
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    };
    return await dio.post(url, data: data);
  }

  // PATCH
  static Future<Response> patchData({required String url, dynamic data}) async {
    final token = await CachHelper.getData(key: 'token');
    dio.options.headers = {
      'Accept': 'application/json',
      'Authorization': 'Bearer $token',
    };
    return await dio.patch(url, data: data);
  }

  // DELETE
  static Future<Response> deleteData({required String url}) async {
    final token = await CachHelper.getData(key: 'token');
    dio.options.headers = {
      'Accept': 'application/json',
      'Authorization': 'Bearer $token',
    };
    return await dio.delete(url);
  }

  // GET for streaming
  static Future<Response> getStream({required String url}) async {
    return await dio.get(
      url,
      options: Options(responseType: ResponseType.stream),
    );
  }
}
