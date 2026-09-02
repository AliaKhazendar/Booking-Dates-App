import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class registerScreen extends StatefulWidget {
  registerScreen({Key? key}) : super(key: key);

  @override
  State<registerScreen> createState() => _registerScreenState();
}

class _registerScreenState extends State<registerScreen> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool hidePassword = true;
  String errorMessage = '';

  Future<void> register() async {
    if (nameController.text.trim().isEmpty ||
        emailController.text.trim().isEmpty ||
        passwordController.text.trim().isEmpty) {
      setState(() {
        errorMessage = 'يرجى تعبئة جميع البيانات';
      });
      return;
    }

    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(
      'user_name',
      nameController.text.trim(),
    );

    await prefs.setString(
      'user_email',
      emailController.text.trim(),
    );

    await prefs.setString(
      'user_password',
      passwordController.text.trim(),
    );

    await prefs.setBool(
      'is_logged_in',
      true,
    );

    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => homeScreen(),
      ),
    );
  }

  @override
  void dispose() {
    nameController.dispose();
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
        appBar: AppBar(
          backgroundColor: Color(0xFFF6FBFC),
          elevation: 0,
          centerTitle: true,
          title: Text(
            'إنشاء حساب',
            style: TextStyle(
              color: Color(0xFF16324F),
              fontWeight: FontWeight.bold,
            ),
          ),
          leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(
              Icons.arrow_forward,
              color: Color(0xFF16324F),
            ),
          ),
        ),
        body: SingleChildScrollView(
          padding: EdgeInsets.all(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: 25),

              Text(
                'مرحبًا بك في موعدي',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFF16324F),
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 10),

              Text(
                'أنشئ حسابك واحصل على تجربة حجز أسهل',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFF6B8793),
                  fontSize: 14,
                ),
              ),

              SizedBox(height: 35),

              inputField(
                controller: nameController,
                label: 'الاسم الكامل',
                hint: 'أحمد محمد',
                icon: Icons.person_outline,
              ),

              SizedBox(height: 15),

              inputField(
                controller: emailController,
                label: 'البريد الإلكتروني',
                hint: 'name@email.com',
                icon: Icons.email_outlined,
              ),

              SizedBox(height: 15),

              Text(
                'كلمة المرور',
                textAlign: TextAlign.right,
                style: TextStyle(
                  color: Color(0xFF16324F),
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 8),

              TextField(
                controller: passwordController,
                obscureText: hidePassword,
                textAlign: TextAlign.right,
                decoration: InputDecoration(
                  hintText: '********',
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
                  fillColor: Colors.white,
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
                ),
              ),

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

              SizedBox(height: 25),

              SizedBox(
                height: 53,
                child: ElevatedButton(
                  onPressed: register,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF168AAD),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(17),
                    ),
                  ),
                  child: Text(
                    'إنشاء الحساب',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget inputField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          label,
          textAlign: TextAlign.right,
          style: TextStyle(
            color: Color(0xFF16324F),
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 8),
        TextField(
          controller: controller,
          textAlign: TextAlign.right,
          decoration: InputDecoration(
            hintText: hint,
            prefixIcon: Icon(
              icon,
              color: Color(0xFF6B8793),
            ),
            filled: true,
            fillColor: Colors.white,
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
          ),
        ),
      ],
    );
  }
}