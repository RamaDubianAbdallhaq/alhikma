// import 'package:alhikma/Models/LoginModel.dart';
// import 'package:alhikma/Models/registerModel.dart';
// import 'package:alhikma/auth/LoginPage.dart';
// import 'package:alhikma/blocs/cubit_app/cubit.dart';
// import 'package:alhikma/blocs/cubit_app/statues.dart';
// import 'package:alhikma/blocs/password_visibility/password_visibility_cubit.dart';
// import 'package:alhikma/secreen/CoursesPage.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';

// import '../../components/defaultButton.dart';
// import '../../components/text.dart';
// import '../../components/textButton.dart';
// import '../../components/textfromfilde.dart';

// class registerPage extends StatelessWidget {
//   final formKey = GlobalKey<FormState>();
//   final usernameController = TextEditingController();
//   final passwordController = TextEditingController();
//   final emailController = TextEditingController();

//   bool obscurePassword = true;
//   @override
//   Widget build(BuildContext context) {
//     return BlocConsumer<LoginCubit, AppSates>(
//       listener: (context, state) {
//         if (state is registerSuccess) {
//           // إذا تم تسجيل الدخول بنجاح
//           ScaffoldMessenger.of(
//             context,
//           ).showSnackBar(SnackBar(content: Text("تم تسجيل الدخول بنجاح")));

//           Navigator.pushReplacement(
//             context,
//             MaterialPageRoute(builder: (context) => CoursesPage()),
//           );
//         } else if (state is registerError) {
//           ScaffoldMessenger.of(
//             context,
//           ).showSnackBar(SnackBar(content: Text(state.message)));
//         }
//       },
//       builder: (context, state) {
//         final theme = Theme.of(context);

//         return Scaffold(
//           backgroundColor: theme.scaffoldBackgroundColor,
//           body: Stack(
//             children: [
//               Container(
//                 height: 280,
//                 decoration: BoxDecoration(
//                   borderRadius: const BorderRadius.only(
//                     bottomLeft: Radius.circular(50),
//                     bottomRight: Radius.circular(50),
//                   ),
//                 ),
//               ),
//               Center(
//                 child: SingleChildScrollView(
//                   child: Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 25.0),
//                     child: Column(
//                       children: [
//                         const SizedBox(height: 50),
//                         CustomText(
//                           text1: "Admin Login ",
//                           size: 36,
//                           fontWeight: FontWeight.bold,
//                           color: theme.colorScheme.onPrimary,
//                         ),
//                         const SizedBox(height: 10),
//                         CustomText(
//                           text1: "Welcome , Director 👋👋",
//                           size: 18,
//                           color: theme.colorScheme.onPrimary,
//                         ),
//                         const SizedBox(height: 50),
//                         Container(
//                           padding: const EdgeInsets.all(30),
//                           decoration: BoxDecoration(
//                             color: theme.cardColor,
//                             borderRadius: BorderRadius.circular(30),
//                           ),
//                           child: Form(
//                             key: formKey,
//                             child: Column(
//                               children: [
//                                 CustomTextFormField(
//                                   controller: usernameController,
//                                   hint: 'Enter your username',
//                                   color: const Color.fromARGB(
//                                     66,
//                                     228,
//                                     222,
//                                     222,
//                                   ),
//                                   keyboardType: TextInputType.text,
//                                   radius: 15,

//                                   prefixIcon: Icon(
//                                     Icons.person,
//                                     color: theme.colorScheme.primary,
//                                   ),
//                                 ),
//                                 const SizedBox(height: 20),

//                                 CustomTextFormField(
//                                   controller: emailController,
//                                   hint: 'Enter your email',
//                                   keyboardType: TextInputType.text,
//                                   radius: 15,
//                                   color: const Color.fromARGB(
//                                     66,
//                                     228,
//                                     222,
//                                     222,
//                                   ),
//                                   prefixIcon: Icon(
//                                     Icons.person,
//                                     color: theme.colorScheme.primary,
//                                   ),
//                                 ),
//                                 const SizedBox(height: 20),
//                                 BlocBuilder<
//                                   PasswordVisibilityCubit,
//                                   PasswordVisibilityState
//                                 >(
//                                   builder: (context, stateVisibility) {
//                                     return CustomTextFormField(
//                                       controller: passwordController,
//                                       hint: 'Enter your password',
//                                       obscureText: stateVisibility.isObscure,
//                                       radius: 15,
//                                       color: const Color.fromARGB(
//                                         66,
//                                         228,
//                                         222,
//                                         222,
//                                       ),
//                                       prefixIcon: Icon(
//                                         Icons.lock,
//                                         color: theme.colorScheme.primary,
//                                       ),
//                                       suffixIcon: IconButton(
//                                         icon: Icon(
//                                           stateVisibility.isObscure
//                                               ? Icons.visibility_off
//                                               : Icons.visibility,
//                                         ),
//                                         onPressed: () {
//                                           context
//                                               .read<PasswordVisibilityCubit>()
//                                               .toggleVisibility();
//                                         },
//                                       ),
//                                     );
//                                   },
//                                 ),

//                                 const SizedBox(height: 30),
//                                 state is LoadingState
//                                     ? CircularProgressIndicator()
//                                     : DefaultButton(
//                                       onTap: () {
//                                         if (formKey.currentState!.validate()) {
//                                           //   بدون  استخدام  موديل  LoginModel
//                                           // LoginCubit.get(context).loginUser(
//                                           //   username: usernameController.text,
//                                           //   password: passwordController.text,
//                                           // );

//                                           //   مع    استخدام  موديل  LoginModel
//                                           LoginCubit.get(context).registerUser(
//                                             registerModel(
//                                               username: usernameController.text,
//                                               password: passwordController.text,
//                                               email: emailController.text,
//                                             ),
//                                           );
//                                         }
//                                       },
//                                       text: 'Sign in',
//                                       color: theme.colorScheme.primary,

//                                       size: 18,
//                                       width: double.infinity,
//                                     ),
//                                 const SizedBox(height: 15),
//                                 Align(
//                                   alignment: Alignment.centerRight,
//                                   child: TextButtonCustom(
//                                     text: "Forgot Password?",
//                                     onTap: () {
//                                       Navigator.push(
//                                         context,
//                                         MaterialPageRoute(
//                                           builder: (_) => AdminLoginPage(),
//                                         ),
//                                       );
//                                     },
//                                     color: theme.colorScheme.secondary,
//                                     size: 14,
//                                     padding: EdgeInsets.zero,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),
//                         const SizedBox(height: 30),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
// }




import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:alhikma/Models/registerModel.dart';
import 'package:alhikma/blocs/cubit_app/cubit.dart';
import 'package:alhikma/blocs/cubit_app/statues.dart';
import 'package:alhikma/secreen/CoursesPage.dart';
import 'package:alhikma/auth/LoginPage.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final formKey = GlobalKey<FormState>();

  final usernameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void dispose() {
    usernameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: BlocConsumer<LoginCubit, AppSates>(
          listener: (context, state) {
            if (state is registerSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("تم إنشاء الحساب بنجاح")),
              );
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => CoursesPage()),
              );
            } else if (state is registerError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.message)),
              );
            }
          },
          builder: (context, state) {
            return Stack(
              children: [
                // المربع الأبيض الخلفي
                Positioned(
                  top: 100,
                  left: 20,
                  right: 20,
                  child: Container(
                    height: 600,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 8,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                  ),
                ),

                // المحتوى
                SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 140),
                  child: Form(
                    key: formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          'إنشاء حساب',
                          style: TextStyle(
                            fontSize: 22,
                            color: const Color(0xFF088395),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 40),

                        // الاسم
                        Align(
                          alignment: Alignment.centerRight,
                          child: Text(
                            'الاسم',
                            style: TextStyle(fontSize: 16, color: Color(0xFF8F8D7D)),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Container(
                          height: 48,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Color(0xFF8F8D7D)),
                          ),
                          child: TextFormField(
                            controller: usernameController,
                            decoration: const InputDecoration(
                              border: InputBorder.none,
                              contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                              hintText: 'أدخل الاسم',
                            ),
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'يرجى إدخال الاسم';
                              }
                              return null;
                            },
                          ),
                        ),
                        const SizedBox(height: 24),

                        // البريد
                        Align(
                          alignment: Alignment.centerRight,
                          child: Text(
                            'البريد الإلكتروني',
                            style: TextStyle(fontSize: 16, color: Color(0xFF8F8D7D)),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Container(
                          height: 48,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Color(0xFF8F8D7D)),
                          ),
                          child: TextFormField(
                            controller: emailController,
                            keyboardType: TextInputType.emailAddress,
                            decoration: const InputDecoration(
                              border: InputBorder.none,
                              contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                              hintText: 'أدخل البريد الإلكتروني',
                            ),
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'يرجى إدخال البريد الإلكتروني';
                              }
                              final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
                              if (!emailRegex.hasMatch(value.trim())) {
                                return 'البريد الإلكتروني غير صالح';
                              }
                              return null;
                            },
                          ),
                        ),
                        const SizedBox(height: 24),

                        // كلمة المرور
                        Align(
                          alignment: Alignment.centerRight,
                          child: Text(
                            'كلمة المرور',
                            style: TextStyle(fontSize: 16, color: Color(0xFF8F8D7D)),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Container(
                          height: 48,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Color(0xFF8F8D7D)),
                          ),
                          child: TextFormField(
                            controller: passwordController,
                            obscureText: true,
                            decoration: const InputDecoration(
                              border: InputBorder.none,
                              contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                              hintText: 'أدخل كلمة المرور',
                            ),
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'يرجى إدخال كلمة المرور';
                              }
                              return null;
                            },
                          ),
                        ),
                        const SizedBox(height: 32),

                        // زر إنشاء حساب
                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF088395),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            onPressed: state is LoadingState
                                ? null
                                : () {
                                    if (formKey.currentState!.validate()) {
                                      LoginCubit.get(context).registerUser(
                                        registerModel(
                                          username: usernameController.text.trim(),
                                          password: passwordController.text.trim(),
                                          email: emailController.text.trim(),
                                        ),
                                      );
                                    }
                                  },
                            child: state is LoadingState
                                ? const CircularProgressIndicator(color: Colors.white)
                                : const Text(
                                    'إنشاء حساب',
                                    style: TextStyle(
                                      fontSize: 18,
                                      color: Colors.white,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}



