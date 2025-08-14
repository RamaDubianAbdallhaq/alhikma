// import 'package:alhikma/Models/LoginModel.dart';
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

// class LoginPage extends StatelessWidget {
//   final formKey = GlobalKey<FormState>();
//   final usernameController = TextEditingController();
//   final passwordController = TextEditingController();
//   bool obscurePassword = true;
//   @override
//   Widget build(BuildContext context) {
//     return BlocConsumer<LoginCubit, AppSates>(
//       listener: (context, state) {
//         if (state is LoginSuccess) {
//           ScaffoldMessenger.of(
//             context,
//           ).showSnackBar(SnackBar(content: Text("تم تسجيل الدخول بنجاح")));

//           // الانتقال مباشرة بعد تحديث الـ UI
//           WidgetsBinding.instance.addPostFrameCallback((_) {
//             Navigator.pushReplacement(
//               context,
//               MaterialPageRoute(builder: (context) => CoursesPage()),
//             );
//           });
//         } else if (state is LoginError) {
//           ScaffoldMessenger.of(
//             context,
//           ).showSnackBar(SnackBar(content: Text(state.message)));
//         }
//       },

//       // listener: (context, state) {
//       //   if (state is LoginSuccess) {
//       //     // إذا تم تسجيل الدخول بنجاح
//       //     ScaffoldMessenger.of(
//       //       context,
//       //     ).showSnackBar(SnackBar(content: Text("تم تسجيل الدخول بنجاح")));

//       //     Navigator.pushReplacement(
//       //       context,
//       //       MaterialPageRoute(builder: (context) => CoursesPage()),
//       //     );
//       //   } else if (state is LoginError) {
//       //     ScaffoldMessenger.of(
//       //       context,
//       //     ).showSnackBar(SnackBar(content: Text(state.message)));
//       //   }
//       // },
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
//                                           LoginCubit.get(context).loginUser(
//                                             LoginModel(
//                                               username: usernameController.text,
//                                               password: passwordController.text,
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
//                                       // Navigator.push(
//                                       //   context,
//                                       //   MaterialPageRoute(
//                                       //     builder: (_) => forgetPassword(),
//                                       //   ),
//                                       // );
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

import 'package:alhikma/Models/LoginModel.dart';
import 'package:alhikma/blocs/cubit_app/cubit.dart';
import 'package:alhikma/blocs/cubit_app/statues.dart';
import 'package:alhikma/blocs/password_visibility/password_visibility_cubit.dart';
import 'package:alhikma/config/AppColors.dart';
import 'package:alhikma/secreen/CoursesPage.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:alhikma/components/defaultButton.dart';
import 'package:alhikma/components/textfromfilde.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';

class LoginPage extends StatelessWidget {
  final formKey = GlobalKey<FormState>();
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LoginCubit, AppSates>(
      listener: (context, state) {
        if (state is LoginSuccess) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text("تم تسجيل الدخول بنجاح")));
          WidgetsBinding.instance.addPostFrameCallback((_) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => CoursesPage()),
            );
          });
        } else if (state is LoginError) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      builder: (context, state) {
        final theme = Theme.of(context);
        return Scaffold(
          backgroundColor: Color(0xFFEFEFEF),
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 24.0,
                vertical: 48.0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(height: 20),

                  SizedBox(height: 40),
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.1),
                          spreadRadius: 2,
                          blurRadius: 10,
                          offset: Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Form(
                      key: formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Center(
                            child: Text(
                              'تسجيل الدخول',
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF00A9A9),
                              ),
                            ),
                          ),

                          SizedBox(height: 150),

                          Align(
                            alignment: Alignment.centerRight,
                            child: Text(
                              ' اسم المستخدم ',
                              style: TextStyle(
                                fontSize: 16,
                                color: Color(0xFF8F8D7D),
                              ),
                            ),
                          ),
                          SizedBox(height: 8),
                          CustomTextFormField(
                            controller: usernameController,
                            hint: '',
                            radius: 10,
                            color: Color(0xFFF7F7F7),
                            prefixIcon: Icon(
                              Icons.email_outlined,
                              color: AppColors.primary,
                            ),
                          ),
                          SizedBox(height: 20),

                          Align(
                            alignment: Alignment.centerRight,
                            child: Text(
                              'كلمة المرور',
                              style: TextStyle(
                                fontSize: 16,
                                color: Color(0xFF8F8D7D),
                              ),
                            ),
                          ),
                          SizedBox(height: 8),
                          BlocBuilder<
                            PasswordVisibilityCubit,
                            PasswordVisibilityState
                          >(
                            builder: (context, stateVisibility) {
                              return CustomTextFormField(
                                controller: passwordController,
                                hint: '',
                                obscureText: stateVisibility.isObscure,
                                radius: 10,
                                color: Color(0xFFF7F7F7),

                                prefixIcon: Icon(
                                  Icons.lock_outline,
                                  color: AppColors.primary,
                                ),
                                suffixIcon: IconButton(
                                  icon: Icon(
                                    stateVisibility.isObscure
                                        ? Icons.visibility_off_outlined
                                        : Icons.visibility_outlined,
                                    color: Colors.grey,
                                  ),
                                  onPressed: () {
                                    context
                                        .read<PasswordVisibilityCubit>()
                                        .toggleVisibility();
                                  },
                                ),
                              );
                            },
                          ),
                          SizedBox(height: 150),
                          Align(
                            alignment: Alignment.centerRight,
                            child: RichText(
                              text: TextSpan(
                                text: 'نسيت كلمة المرور؟ ',
                                style: TextStyle(
                                  color: Colors.black54,
                                  fontSize: 14,
                                ),
                                children: <TextSpan>[
                                  TextSpan(
                                    text: 'إعادة تعيين كلمة المرور',
                                    style: TextStyle(
                                      color: const Color.fromARGB(
                                        255,
                                        134,
                                        28,
                                        28,
                                      ),
                                      fontWeight: FontWeight.bold,
                                    ),
                                    recognizer:
                                        TapGestureRecognizer()
                                          ..onTap = () {
                                            // Add your navigation logic for forgot password here
                                          },
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(height: 30),
                          state is LoadingState
                              ? Center(child: CircularProgressIndicator())
                              : DefaultButton(
                                onTap: () {
                                  if (formKey.currentState!.validate()) {
                                    LoginCubit.get(context).loginUser(
                                      LoginModel(
                                        username: usernameController.text,
                                        password: passwordController.text,
                                      ),
                                    );
                                  }
                                },
                                text: 'تسجيل الدخول',
                                color: AppColors.primary,
                                size: 18,
                                width: double.infinity,
                              ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
