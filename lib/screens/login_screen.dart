import 'package:flutter/material.dart';

import '../services/local_auth_service.dart';
import 'home_screen.dart';
import 'register_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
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

    final result = await LocalAuthService.instance.login(
      email: email,
      password: password,
    );

    if (!mounted) return;

    if (result == LoginResult.noAccount) {
      setState(() {
        isLoading = false;
        errorMessage = 'لا يوجد حساب مسجل، يرجى إنشاء حساب أولًا';
      });
      return;
    }

    // التحقق من البيانات
    if (result == LoginResult.invalidCredentials) {
      setState(() {
        isLoading = false;
        errorMessage = 'البريد الإلكتروني أو كلمة المرور غير صحيحة';
      });
      return;
    }

    setState(() {
      isLoading = false;
    });

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const HomeScreen()),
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
        backgroundColor: const Color(0xFFF6FBFC),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 40),

                const Text(
                  'صحتك تبدأ بخطوة',
                  style: TextStyle(
                    color: Color(0xFF168AAD),
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 12),

                const Text(
                  'احجز موعدك الطبي\nبكل سهولة',
                  style: TextStyle(
                    color: Color(0xFF16324F),
                    fontSize: 34,
                    height: 1.25,
                    fontWeight: FontWeight.w800,
                  ),
                ),

                const SizedBox(height: 16),

                const Text(
                  'اختر الطبيب والوقت المناسب لك، '
                      'وخلي موعدك دائمًا تحت السيطرة.',
                  style: TextStyle(
                    color: Color(0xFF6B8793),
                    fontSize: 15,
                    height: 1.6,
                  ),
                ),

                const SizedBox(height: 45),

                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: const Color(0xFFD7E9EC)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // البريد الإلكتروني
                      const Text(
                        'البريد الإلكتروني',
                        style: TextStyle(
                          color: Color(0xFF16324F),
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 10),

                      TextField(
                        controller: emailController,
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                          hintText: 'name@email.com',
                          hintStyle: const TextStyle(
                            color: Color(0xFF6B8793),
                            fontSize: 14,
                          ),
                          prefixIcon: const Icon(
                            Icons.email_outlined,
                            color: Color(0xFF6B8793),
                          ),
                          filled: true,
                          fillColor: const Color(0xFFF6FBFC),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: const BorderSide(color: Color(0xFFD7E9EC)),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: const BorderSide(color: Color(0xFFD7E9EC)),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: const BorderSide(
                              color: Color(0xFF168AAD),
                              width: 1.5,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 15),

                      // كلمة المرور
                      const Text(
                        'كلمة المرور',
                        style: TextStyle(
                          color: Color(0xFF16324F),
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 10),

                      TextField(
                        controller: passwordController,
                        obscureText: hidePassword,
                        decoration: InputDecoration(
                          hintText: '********',
                          hintStyle: const TextStyle(
                            color: Color(0xFF6B8793),
                            fontSize: 14,
                          ),
                          prefixIcon: const Icon(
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
                              color: const Color(0xFF6B8793),
                            ),
                          ),
                          filled: true,
                          fillColor: const Color(0xFFF6FBFC),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: const BorderSide(color: Color(0xFFD7E9EC)),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: const BorderSide(color: Color(0xFFD7E9EC)),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: const BorderSide(
                              color: Color(0xFF168AAD),
                              width: 1.5,
                            ),
                          ),
                        ),
                      ),

                      // رسالة الخطأ
                      if (errorMessage.isNotEmpty) ...[
                        const SizedBox(height: 10),
                        Text(
                          errorMessage,
                          style: const TextStyle(color: Colors.red, fontSize: 12),
                        ),
                      ],

                      const SizedBox(height: 20),

                      // زر تسجيل الدخول
                      SizedBox(
                        height: 52,
                        child: ElevatedButton.icon(
                          onPressed: isLoading ? null : login,
                          icon: isLoading
                              ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2,
                            ),
                          )
                              : const Icon(Icons.arrow_forward, color: Colors.white),
                          label: const Text(
                            'الدخول إلى حسابي',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF168AAD),
                            disabledBackgroundColor: const Color(0xFF8BBFCA),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(17),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 12),

                      // إنشاء حساب
                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const RegisterScreen(),
                            ),
                          );
                        },
                        child: const Text.rich(
                          TextSpan(
                            text: 'ليس لديك حساب؟ ',
                            style: TextStyle(color: Color(0xFF6B8793)),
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

                const SizedBox(height: 18),
              ],
            ),
          ),
        ),
      ),
    );
  }
}