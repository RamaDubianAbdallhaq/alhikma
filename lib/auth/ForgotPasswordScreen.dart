import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  int _currentStep = 0;
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _newPasswordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();
  final List<TextEditingController> _pinControllers = List.generate(
    6,
    (index) => TextEditingController(),
  );
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _emailController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    for (var controller in _pinControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  // بناء شاشة إدخال البريد الإلكتروني
  Widget _buildEmailStep() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // عنوان الشاشة
          const Text(
            'إعادة تعيين كلمة المرور',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF00A9A9),
            ),
          ),
          const SizedBox(height: 40),
          // صورة توضيحية
          Image.asset(
            'assets/images/forgot_password.gif',
            height: 200,
          ), // يمكنك استبدال هذا برمز SVG
          const SizedBox(height: 20),
          const Text(
            'سيرسل لبريدك الإلكتروني رمز تحقق من 6 خانات',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16, color: Colors.black54),
          ),
          const SizedBox(height: 30),
          // حقل البريد الإلكتروني
          _buildInputField(
            controller: _emailController,
            hintText: 'youruser123@gmail.com',
            keyboardType: TextInputType.emailAddress,
          ),
          const SizedBox(height: 40),
          // زر "إرسال الرمز"
          _buildButton(
            text: 'إرسال الرمز',
            onTap: () {
              // منطق إرسال الرمز هنا
              setState(() {
                _currentStep = 1;
              });
            },
          ),
        ],
      ),
    );
  }

  // بناء شاشة إدخال رمز التحقق
  Widget _buildVerificationStep() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Text(
            'إعادة تعيين كلمة المرور',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF00A9A9),
            ),
          ),
          const SizedBox(height: 40),
          const Text(
            'أدخل رمز التحقق الذي تم إرساله',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16, color: Colors.black54),
          ),
          const SizedBox(height: 20),
          // حقول إدخال رمز التحقق
          Directionality(
            textDirection:
                TextDirection.ltr, // استخدام اتجاه يسار لليمين لأرقام الـ PIN
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(
                6,
                (index) => SizedBox(
                  width: 45,
                  child: TextFormField(
                    controller: _pinControllers[index],
                    textAlign: TextAlign.center,
                    keyboardType: TextInputType.number,
                    maxLength: 1,
                    onChanged: (value) {
                      if (value.isNotEmpty && index < 5) {
                        FocusScope.of(context).nextFocus();
                      }
                    },
                    decoration: InputDecoration(
                      contentPadding: const EdgeInsets.symmetric(
                        vertical: 16.0,
                      ),
                      counterText: "",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: const BorderSide(color: Color(0xFF00A9A9)),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          // رابط "لم يصلك الرمز؟"
          TextButton(
            onPressed: () {
              // منطق إعادة إرسال الرمز هنا
            },
            child: const Text(
              'لم يصلك الرمز؟ إرسال مرة أخرى',
              style: TextStyle(
                color: Color(0xFF00A9A9),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 30),
          // زر "تحقق"
          _buildButton(
            text: 'تحقق',
            onTap: () {
              // منطق التحقق من الرمز هنا
              setState(() {
                _currentStep = 2;
              });
            },
          ),
        ],
      ),
    );
  }

  // بناء شاشة تعيين كلمة المرور
  Widget _buildResetPasswordStep() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'إعادة تعيين كلمة المرور',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF00A9A9),
            ),
          ),
          const SizedBox(height: 40),
          Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // حقل كلمة المرور الجديدة
                _buildInputField(
                  controller: _newPasswordController,
                  hintText: 'كلمة المرور',
                  obscureText: true,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'يرجى إدخال كلمة مرور';
                    }
                    if (value.length < 8) {
                      return 'يجب أن تكون كلمة المرور 8 أحرف على الأقل';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),
                // حقل تأكيد كلمة المرور
                _buildInputField(
                  controller: _confirmPasswordController,
                  hintText: 'تأكيد كلمة المرور',
                  obscureText: true,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'يرجى تأكيد كلمة المرور';
                    }
                    if (value != _newPasswordController.text) {
                      return 'كلمات المرور غير متطابقة';
                    }
                    return null;
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 40),
          // زر "تعيين"
          _buildButton(
            text: 'تعيين',
            onTap: () {
              if (_formKey.currentState!.validate()) {
                // منطق تعيين كلمة المرور الجديدة هنا
                // يمكنك العودة إلى شاشة تسجيل الدخول بعد النجاح
                Navigator.pop(context);
              }
            },
          ),
        ],
      ),
    );
  }

  // دالة مساعدة لإنشاء حقول الإدخال
  Widget _buildInputField({
    required TextEditingController controller,
    required String hintText,
    bool obscureText = false,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      validator: validator,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: const TextStyle(color: Color(0xFFC0C0C0)),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 16,
        ),
        filled: true,
        fillColor: const Color(0xFFF7F7F7),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Color(0xFF00A9A9)),
        ),
      ),
    );
  }

  // دالة مساعدة لإنشاء الأزرار
  Widget _buildButton({required String text, required VoidCallback onTap}) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF00A9A9),
          padding: const EdgeInsets.symmetric(vertical: 16.0),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEFEFEF),
      // استخدم Directionality لضمان اتجاه النص من اليمين لليسار
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    spreadRadius: 2,
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                child:
                    _currentStep == 0
                        ? _buildEmailStep()
                        : _currentStep == 1
                        ? _buildVerificationStep()
                        : _buildResetPasswordStep(),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
