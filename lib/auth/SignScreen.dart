import 'package:alhikma/auth/LoginPage.dart';
import 'package:alhikma/auth/register.dart';
import 'package:flutter/material.dart';


class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            // المربع الأبيض الخلفي
            Positioned(
              top: 60,
              left: 20,
              child: Container(
                width: 350,
                height: 700,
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

            // النص العلوي "جاهز لنتعلم المزيد؟"
            Positioned(
              top: 100,
              left: 112,
              child: SizedBox(
                width: 167,
                height: 37,
                child: Text(
                  'جاهز لنتعلم المزيد؟',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF088395),
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),

            // صورة
            Positioned(
              top: 172,
              left: 95,
              child: SizedBox(
                width: 200,
                height: 200,
                child: Image.asset(
                  'assets/images/computer.gif',
                  fit: BoxFit.contain,
                ),
              ),
            ),

            // زر إنشاء حساب
            Positioned(
              top: 434,
              left: 39,
              child: SizedBox(
                width: 312,
                height: 54,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF088395),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => RegisterPage()),
                    );
                  },
                  child: Text(
                    'إنشاء حساب',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),

            // النص "لديك حساب بالفعل؟"
            Positioned(
              top: 515,
              left: 184,
              child: SizedBox(
                width: 133,
                height: 30,
                child: Text(
                  'لديك حساب بالفعل؟ ',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.black,
                  ),
                ),
              ),
            ),

            // النص "تسجيل دخول" مع خط تحته
            Positioned(
              top: 515,
              left: 74,
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => LoginPage()),
                  );
                },
                child: SizedBox(
                  width: 89,
                  height: 32,
                  child: Text(
                    'تسجيل دخول',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.red,
                      fontWeight: FontWeight.bold,
                      decoration: TextDecoration.underline,
                      decorationColor: Colors.red,
                    ),
                  ),
                ),
              ),
            ),

            // الخط الفاصل مع كلمة "أو"
            Positioned(
              top: 600,
              left: 83,
              child: Row(
                children: [
                  Container(
                    width: 90,
                    height: 1,
                    color: Color(0xFFAAAAAA),
                  ),
                  SizedBox(width: 8),
                  Text('أو', style: TextStyle(fontSize: 14)),
                  SizedBox(width: 8),
                  Container(
                    width: 90,
                    height: 1,
                    color: Color(0xFFAAAAAA),
                  ),
                ],
              ),
            ),

            // زر تصفح التطبيق
            Positioned(
              top: 639,
              left: 39,
              child: SizedBox(
                width: 312,
                height: 54,
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: Color(0xFF088395)),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: () {
                    // Navigator.push(
                    //   context,
                    //   MaterialPageRoute(builder: (_) => HomeScreen()),
                    // );
                  },
                  child: Text(
                    'تصفح التطبيق',
                    style: TextStyle(
                      fontSize: 20,
                      color: Color(0xFF088395),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

