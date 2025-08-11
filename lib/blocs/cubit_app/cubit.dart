

// class LoginCubit extends Cubit<AppSates> {
//   LoginCubit() : super(AppInitialState());

//   List<TeacherReadModel> teachers = [];

//   List<ClassModel> classes = [];
//   List<Student> students = [];
//   List<BusMentorModelGet> BusMentor = [];

//   List<PerantModelGet> PerantModel = [];

//   static LoginCubit get(context) => BlocProvider.of(context);

//   void loginUser(LoginModel loginModel) async {
//     emit(LoadingState());

//     try {
//       final response = await DioHelper.postData(
//         url: 'admin/auth/login',
//         data: loginModel.toMap(), // ⬅️ استخدام موديل
//       );

//       print("RESPONSE DATA => ${response.data}");

//       final responseData = response.data;

//       final String token = responseData['access_token'] ?? '';
//       final String refreshToken = responseData['refresh_token'] ?? '';

//       await CachHelper.saveData(key: 'token', value: token);
//       await CachHelper.saveData(key: 'refresh_token', value: refreshToken);

//       setToken(token);
//       setRefreshToken(refreshToken);

//       emit(LoginSuccess(token));
//     } catch (error) {
//       print("Login Error: $error");
//       emit(
//         LoginError("فشل تسجيل الدخول. تأكد من اسم المستخدم أو كلمة المرور."),
//       );
//     }
//   }



// ///////////////
//   Future<Map<String, int>> getDashboardCounts() async {
//   // استدعي كل دوال الجلب واحدًا تلو الآخر
//   getStudents();
//    getTeachers();
//    getBusMentor();
//    getClasses();
//    getPerant();

//   return {
//     'students': students.length,
//     'teachers': teachers.length,
//     'busMentors': BusMentor.length,
//     'parents': PerantModel.length,
//     'classes': classes.length,
//   };
// }




//   void createTeacher(TeacherModel teacher) async {
//     emit(LoadingState());

//     try {
//       final response = await DioHelper.postData(
//         url: 'admin/users/teacher',
//         data: teacher.toMap(),
//       );

//       print("✅ تم إضافة المعلمة: ${response.data}");
//       emit(TeacherSuccess());
//     } catch (e) {
//       print("❌ فشل الإضافة: $e");
//       emit(TeacherError("فشل في إنشاء المعلمة"));
//     }
//   }

//   void getTeachers() async {
//     emit(LoadingState());

//     try {
//       final response = await DioHelper.getData(url: 'admin/users/teachers');

//       print("🎓 Teachers: ${response.data}");

//       final List<dynamic> data = response.data;

//       teachers = data.map((json) => TeacherReadModel.fromMap(json)).toList();

//       emit(TeacherSuccess());
//     } catch (e) {
//       print("❌ Error fetching teachers: $e");
//       emit(TeacherError("فشل تحميل قائمة الأساتذة"));
//     }
//   }

//   //////////////////////////////////////////////////////////

//   void createParent(ParentModel parent) async {
//     emit(LoadingState());

//     try {
//       final response = await DioHelper.postData(
//         url: 'admin/users/parent',
//         data: parent.toMap(),
//       );

//       print("✅ تم إضافةالاباء: ${response.data}");
//       emit(ParentSuccess());
//     } catch (e) {
//       print("❌ فشل الإضافة: $e");
//       emit(ParentError("فشل في إنشاء الاب"));
//     }
//   }

//   void getPerant() async {
//     emit(LoadingState());
//     try {
//       final response = await DioHelper.getData(url: 'admin/users/parents');
//       print("📚 BusMentor: ${response.data}");

//       final List<dynamic> data = response.data;

//       PerantModel = data.map((json) => PerantModelGet.fromMap(json)).toList();

//       emit(ParentSuccess());
//     } catch (e) {
//       print("❌ Error fetching classes: $e");
//       emit(ParentError("فشل تحميل قائمة BusMentor"));
//     }
//   }

//   ///////////////////////////////

//   void createBusMentor(BusMentorModel model) async {
//     emit(LoadingState());

//     try {
//       final response = await DioHelper.postData(
//         url: 'admin/users/bus-mentor',
//         data: model.toMap(),
//       );

//       print("✅ تم إنشاء Bus Mentor: ${response.data}");
//       emit(CreateBusMentorSuccess());
//     } catch (e) {
//       print("❌ فشل إنشاء Bus Mentor: ${e.toString()}");

//       emit(CreateBusMentorError("خطأ: ${e.toString()}"));
//     }
//   }

//   void getBusMentor() async {
//     emit(LoadingState());
//     try {
//       final response = await DioHelper.getData(url: 'admin/users/bus-mentors');
//       print("📚 BusMentor: ${response.data}");

//       final List<dynamic> data = response.data;

//       BusMentor = data.map((json) => BusMentorModelGet.fromMap(json)).toList();

//       emit(CreateBusMentorSuccess());
//     } catch (e) {
//       print("❌ Error fetching classes: $e");
//       emit(CreateBusMentorError("فشل تحميل قائمة BusMentor"));
//     }
//   }

//   ///////////////////////////////

//   void createClass(ClassModel model) async {
//     emit(LoadingState());

//     try {
//       final response = await DioHelper.postData(
//         url: 'admin/classes',
//         data: model.toMap(),
//       );
//       print("✅ تم إنشاء الصف: ${response.data}");
//       emit(CreateClassSuccess());
//     } catch (e) {
//       print("❌ فشل إنشاء الصف:${e.toString()}");
//       emit(CreateClassError("فشل في إنشاء الصف"));
//     }
//   }

//   void getClasses() async {
//     emit(LoadingState());
//     try {
//       final response = await DioHelper.getData(url: 'admin/classes');
//       print("📚 Classes: ${response.data}");

//       final List<dynamic> data = response.data;

//       classes = data.map((json) => ClassModel.fromMap(json)).toList();

//       emit(CreateClassSuccess()); // أو اعمل State جديد مثلا ClassesSuccess
//     } catch (e) {
//       print("❌ Error fetching classes: $e");
//       emit(CreateClassError("فشل تحميل قائمة الصفوف"));
//     }
//   }

//   void updateClass(ClassModel model) async {
//     emit(LoadingState());

//     try {
//       final response = await DioHelper.patchData(
//         url: 'admin/classes/1/teacher',
//         // /admin/classes/1/teacher
//         data: {'teacher_id': model.teacher_id},
//       );

//       print("✅ Class Updated: ${response.data}");
//       emit(CreateClassSuccess());

//       // الصحيح:
//       getClasses(); // جلب الصفوف المحدثة وليس الطلاب
//     } catch (e) {
//       print("❌ Class Update Failed: $e");
//       emit(CreateClassError("فشل تحديث الصف: ${e.toString()}"));
//     }
//   }

//   /////////////////////////////
//   void createStudent(Student student) async {
//     emit(LoadingState());

//     try {
//       final response = await DioHelper.postData(
//         url: 'admin/students',
//         data: student.toMap(),
//       );

//       print("✅ Student Created: ${response.data}");
//       emit(StudentSuccess());
      
//     } catch (e) {
//       print("❌ Student Creation Failed: $e");
//       emit(StudentError("فشل في إنشاء الطالب:${e.toString()}"));
//     }
//   }

//   void getStudents() async {
//     emit(LoadingState());
//     try {
//       final response = await DioHelper.getData(url: 'admin/students');
//       print("👨‍🎓 Students: ${response.data}");

//       final List<dynamic> data = response.data;

//       students = data.map((json) => Student.fromMap(json)).toList();

//       emit(StudentSuccess());
//     } catch (e) {
//       print("❌ Error fetching students: $e");
//       emit(StudentError("فشل تحميل قائمة الطلاب"));
//     }
//   }

//   void updateStudent(Student student) async {
//     emit(LoadingState());

//     try {
//       final response = await DioHelper.patchData(
//         url: 'admin/students/${student.id}/fees',
//         data: {'fees': student.fees},
//       );

//       print("✅ Student Updated: ${response.data}");
//       emit(StudentSuccess());

//       // بعد التحديث، جلب قائمة الطلاب مجددًا
//       getStudents();
//     } catch (e) {
//       print("❌ Student Update Failed: $e");
//       emit(StudentError("فشل تحديث الطالب: ${e.toString()}"));
//     }
//   }


//   void updateStudentclass(Student student) async {
//     emit(LoadingState());

//     try {
//       final response = await DioHelper.patchData(
//         url: 'admin/students/${student.id}/fees',
//         data: {'fees': student.fees}, 
//       );

//       print("✅ Student Updated: ${response.data}");
//       emit(StudentSuccess());

//       // بعد التحديث، جلب قائمة الطلاب مجددًا
//       getStudents();
//     } catch (e) {
//       print("❌ Student Update Failed: $e");
//       emit(StudentError("فشل تحديث الطالب: ${e.toString()}"));
//     }
//   }


// }








// ///مثلاً، في أي عملية تحتاج بيانات محمية:

// ////    اذا  كان  توكن منتهي  صلاحية  import 'package:flutter_bloc/flutter_bloc.dart';
// // import 'package:dio/dio.dart';

// // abstract class AuthState {}
// // class AuthInitial extends AuthState {}
// // class AuthLoading extends AuthState {}
// // class AuthSuccess extends AuthState {
// //   final dynamic data;
// //   AuthSuccess(this.data);
// // }
// // class AuthError extends AuthState {
// //   final String message;
// //   AuthError(this.message);
// // }
// // class AuthLoggedOut extends AuthState {}

// // class AuthCubit extends Cubit<AuthState> {
// //   AuthCubit() : super(AuthInitial());

// //   Future<void> fetchProtectedData() async {
// //     emit(AuthLoading());
// //     try {
// //       final response = await DioHelper.getData(url: 'some/protected/endpoint');
// //       emit(AuthSuccess(response.data));
// //     } on DioError catch (e) {
// //       if (e.response?.statusCode == 401) {
// //         // التوكن منتهي، جرب تحدث التوكن
// //         bool refreshSuccess = await DioHelper.refreshTokenFunction();
// //         if (refreshSuccess) {
// //           // جرب تعيد الطلب مع التوكن الجديد
// //           try {
// //             final retryResponse = await DioHelper.getData(url: 'some/protected/endpoint');
// //             emit(AuthSuccess(retryResponse.data));
// //           } catch (retryError) {
// //             emit(AuthError('فشل إعادة المحاولة بعد تحديث التوكن'));
// //           }
// //         } else {
// //           // فشل تحديث التوكن، لازم تسجل خروج
// //           emit(AuthLoggedOut());
// //         }
// //       } else {
// //         emit(AuthError(e.message ?? 'حدث خطأ غير متوقع'));
// //       }
// //     }
// //   }
// // }









//  //   بدون  استخدام  موديل  LoginModel
//   // void loginUser({required String username, required String password}) async {
//   //   emit(LoginLoading());

//   //   try {
//   //     final response = await DioHelper.postData(
//   //       url: 'admin/auth/login',
//   //       data: {"username": username, "password": password},
//   //     );

//   //     print("RESPONSE DATA => ${response.data}");

//   //     final responseData = response.data;

//   //     // استخراج التوكن من البيانات القادمة من API
//   //     final String token = responseData['access_token'] ?? '';
//   //     final String refreshToken = responseData['refresh_token'] ?? '';

//   //     // حفظ التوكن في التخزين المحلي
//   //     await CachHelper.saveData(key: 'token', value: token);
//   //     await CachHelper.saveData(key: 'refresh_token', value: refreshToken);

//   //     // تحديث التوكن المستخدم مع Dio
//   //     setToken(token);
//   //     setRefreshToken(refreshToken);

//   //     emit(LoginSuccess(token));
//   //   } catch (error) {
//   //     print("Login Error: $error");
//   //     emit(
//   //       LoginError("فشل تسجيل الدخول. تأكد من اسم المستخدم أو كلمة المرور."),
//   //     );
//   //   }
//   // }
