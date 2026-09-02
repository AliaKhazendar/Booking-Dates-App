import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'home_screen.dart';
import 'register_screen.dart';

class loginScreen extends StatefulWidget {
  loginScreen({Key? key}) : super(key: key);

  @override
  State<loginScreen> createState() => _loginScreenState();
}

class _loginScreenState extends State<loginScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool hidePassword = true;
  bool isLoading = false;

  String errorMessage = '';

  Future<void> login() async {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    // التحقق من تعبئة الحقول
    if (email.isEmpty || password.isEmpty) {
      setState(() {
        errorMessage = 'يرجى إدخال البريد الإلكتروني وكلمة المرور';
      });
      return;
    }

    setState(() {
      isLoading = true;
      errorMessage = '';
    });

    final prefs = await SharedPreferences.getInstance();

    // جلب بيانات الحساب المسجلة
    final savedEmail = prefs.getString('user_email');
    final savedPassword = prefs.getString('user_password');

    // لا يوجد حساب
    if (savedEmail == null || savedPassword == null) {
      setState(() {
        isLoading = false;
        errorMessage = 'لا يوجد حساب مسجل، يرجى إنشاء حساب أولًا';
      });
      return;
    }

    // التحقق من البيانات
    if (email != savedEmail || password != savedPassword) {
      setState(() {
        isLoading = false;
        errorMessage = 'البريد الإلكتروني أو كلمة المرور غير صحيحة';
      });
      return;
    }

    // تسجيل الدخول بنجاح
    await prefs.setBool('is_logged_in', true);

    if (!mounted) return;

    setState(() {
      isLoading = false;
    });

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => homeScreen(),
      ),
    );
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Color(0xFFF6FBFC),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 28,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(height: 25),

                // شعار التطبيق
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      'موعدي',
                      style: TextStyle(
                        color: Color(0xFF16324F),
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(width: 10),
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: Color(0xFF168AAD),
                        borderRadius: BorderRadius.circular(17),
                      ),
                      child: Icon(
                        Icons.add,
                        color: Colors.white,
                        size: 27,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 80),

                Text(
                  'صحتك تبدأ بخطوة',
                  textAlign: TextAlign.right,
                  style: TextStyle(
                    color: Color(0xFF168AAD),
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 12),

                Text(
                  'احجز موعدك الطبي\nبكل سهولة',
                  textAlign: TextAlign.right,
                  style: TextStyle(
                    color: Color(0xFF16324F),
                    fontSize: 34,
                    height: 1.25,
                    fontWeight: FontWeight.w800,
                  ),
                ),

                SizedBox(height: 16),

                Text(
                  'اختر الطبيب والوقت المناسب لك، '
                      'وخلي موعدك دائمًا تحت السيطرة.',
                  textAlign: TextAlign.right,
                  style: TextStyle(
                    color: Color(0xFF6B8793),
                    fontSize: 15,
                    height: 1.6,
                  ),
                ),

                SizedBox(height: 55),

                Container(
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(
                      color: Color(0xFFD7E9EC),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // البريد الإلكتروني
                      Text(
                        'البريد الإلكتروني',
                        textAlign: TextAlign.right,
                        style: TextStyle(
                          color: Color(0xFF16324F),
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 10),

                      TextField(
                        controller: emailController,
                        keyboardType: TextInputType.emailAddress,
                        textAlign: TextAlign.right,
                        decoration: InputDecoration(
                          hintText: 'name@email.com',
                          hintStyle: TextStyle(
                            color: Color(0xFF6B8793),
                            fontSize: 14,
                          ),
                          prefixIcon: Icon(
                            Icons.email_outlined,
                            color: Color(0xFF6B8793),
                          ),
                          filled: true,
                          fillColor: Color(0xFFF6FBFC),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: BorderSide(
                              color: Color(0xFFD7E9EC),
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: BorderSide(
                              color: Color(0xFFD7E9EC),
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: BorderSide(
                              color: Color(0xFF168AAD),
                              width: 1.5,
                            ),
                          ),
                        ),
                      ),

                      SizedBox(height: 15),

                      // كلمة المرور
                      Text(
                        'كلمة المرور',
                        textAlign: TextAlign.right,
                        style: TextStyle(
                          color: Color(0xFF16324F),
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 10),

                      TextField(
                        controller: passwordController,
                        obscureText: hidePassword,
                        textAlign: TextAlign.right,
                        decoration: InputDecoration(
                          hintText: '********',
                          hintStyle: TextStyle(
                            color: Color(0xFF6B8793),
                            fontSize: 14,
                          ),
                          prefixIcon: Icon(
                            Icons.lock_outline,
                            color: Color(0xFF6B8793),
                          ),
                          suffixIcon: IconButton(
                            onPressed: () {
                              setState(() {
                                hidePassword = !hidePassword;
                              });
                            },
                            icon: Icon(
                              hidePassword
                                  ? Icons.visibility_off_outlined
                                  : Icons.visibility_outlined,
                              color: Color(0xFF6B8793),
                            ),
                          ),
                          filled: true,
                          fillColor: Color(0xFFF6FBFC),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: BorderSide(
                              color: Color(0xFFD7E9EC),
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: BorderSide(
                              color: Color(0xFFD7E9EC),
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: BorderSide(
                              color: Color(0xFF168AAD),
                              width: 1.5,
                            ),
                          ),
                        ),
                      ),

                      // رسالة الخطأ
                      if (errorMessage.isNotEmpty) ...[
                        SizedBox(height: 10),
                        Text(
                          errorMessage,
                          textAlign: TextAlign.right,
                          style: TextStyle(
                            color: Colors.red,
                            fontSize: 12,
                          ),
                        ),
                      ],

                      SizedBox(height: 20),

                      // زر تسجيل الدخول
                      SizedBox(
                        height: 52,
                        child: ElevatedButton.icon(
                          onPressed: isLoading ? null : login,
                          icon: isLoading
                              ? SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2,
                            ),
                          )
                              : Icon(
                            Icons.arrow_back,
                            color: Colors.white,
                          ),
                          label: Text(
                            isLoading
                                ? 'جاري الدخول...'
                                : 'الدخول إلى حسابي',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xFF168AAD),
                            disabledBackgroundColor:
                            Color(0xFF8BBFCA),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(17),
                            ),
                          ),
                        ),
                      ),

                      SizedBox(height: 12),

                      // إنشاء حساب
                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  registerScreen(),
                            ),
                          );
                        },
                        child: Text.rich(
                          TextSpan(
                            text: 'ليس لديك حساب؟ ',
                            style: TextStyle(
                              color: Color(0xFF6B8793),
                            ),
                            children: [
                              TextSpan(
                                text: 'إنشاء حساب',
                                style: TextStyle(
                                  color: Color(0xFF168AAD),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 18),

                Text(
                  'نسخة تجريبية لمشروع جامعي',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color(0xFF6B8793),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}