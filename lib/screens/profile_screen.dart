import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'login_screen.dart';

class profileScreen extends StatefulWidget {
  profileScreen({Key? key}) : super(key: key);

  @override
  State<profileScreen> createState() => _profileScreenState();
}

class _profileScreenState extends State<profileScreen> {
  String userName = '';
  String userEmail = '';

  @override
  void initState() {
    super.initState();
    loadUserData();
  }

  Future<void> loadUserData() async {
    final prefs = await SharedPreferences.getInstance();

    final name = prefs.getString('user_name') ?? '';
    final email = prefs.getString('user_email') ?? '';

    if (!mounted) return;

    setState(() {
      userName = name;
      userEmail = email;
    });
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
            'حسابي',
            style: TextStyle(
              color: Color(0xFF16324F),
              fontSize: 21,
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
          padding: EdgeInsets.all(20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // بطاقة المستخدم
              Container(
                padding: EdgeInsets.all(20),

                decoration: BoxDecoration(
                  color: Color(0xFF168AAD),
                  borderRadius: BorderRadius.circular(24),
                ),

                child: Row(
                  children: [
                    // صورة المستخدم
                    Container(
                      width: 68,
                      height: 68,

                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(23),
                      ),

                      child: Icon(
                        Icons.person,
                        color: Color(0xFF168AAD),
                        size: 38,
                      ),
                    ),

                    SizedBox(width: 14),

                    // بيانات المستخدم
                    Expanded(
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.end,
                        children: [
                          Text(
                            'مرحبًا بك',
                            style: TextStyle(
                              color: Color(0xFFD9F0F0),
                              fontSize: 13,
                            ),
                          ),

                          SizedBox(height: 5),

                          Text(
                            userName.isEmpty
                                ? 'المستخدم'
                                : userName,
                            textAlign: TextAlign.right,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          SizedBox(height: 5),

                          Text(
                            userEmail,
                            textAlign: TextAlign.right,
                            style: TextStyle(
                              color: Color(0xFFD9F0F0),
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 22),

              // الإحصائيات
              Container(
                padding: EdgeInsets.symmetric(
                  vertical: 20,
                ),

                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: Color(0xFFD7E9EC),
                  ),
                ),

                child: Row(
                  mainAxisAlignment:
                  MainAxisAlignment.spaceEvenly,
                  children: [
                    statisticItem(
                      number: '2',
                      title: 'مواعيد قادمة',
                    ),

                    Container(
                      width: 1,
                      height: 38,
                      color: Color(0xFFD7E9EC),
                    ),

                    statisticItem(
                      number: '5',
                      title: 'إجمالي المواعيد',
                    ),
                  ],
                ),
              ),

              SizedBox(height: 25),

              Text(
                'إعدادات الحساب',
                textAlign: TextAlign.right,
                style: TextStyle(
                  color: Color(0xFF16324F),
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 12),

              // قائمة الإعدادات
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 5,
                ),

                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: Color(0xFFD7E9EC),
                  ),
                ),

                child: Column(
                  children: [
                    profileOption(
                      icon: Icons.person_outline,
                      title: 'المعلومات الشخصية',
                      onTap: () {
                        showMessage(
                          context,
                          'المعلومات الشخصية',
                        );
                      },
                    ),

                    profileOption(
                      icon: Icons.notifications_none,
                      title: 'الإشعارات',
                      onTap: () {
                        showMessage(
                          context,
                          'إعدادات الإشعارات سيتم إضافتها لاحقًا',
                        );
                      },
                    ),

                    profileOption(
                      icon: Icons.help_outline,
                      title: 'المساعدة والدعم',
                      onTap: () {
                        showMessage(
                          context,
                          'قسم المساعدة سيتم إضافته لاحقًا',
                        );
                      },
                    ),

                    profileOption(
                      icon: Icons.logout,
                      title: 'تسجيل الخروج',
                      iconColor: Colors.red,
                      textColor: Colors.red,
                      onTap: () {
                        showLogoutDialog(context);
                      },
                    ),
                  ],
                ),
              ),

              SizedBox(height: 30),

              Text(
                'موعدي • الإصدار التجريبي 1.0',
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
    );
  }

  // عنصر الإحصائيات
  Widget statisticItem({
    required String number,
    required String title,
  }) {
    return Column(
      children: [
        Text(
          number,
          style: TextStyle(
            color: Color(0xFF16324F),
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),

        SizedBox(height: 5),

        Text(
          title,
          style: TextStyle(
            color: Color(0xFF6B8793),
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  // عنصر من قائمة الإعدادات
  Widget profileOption({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    Color iconColor = const Color(0xFF168AAD),
    Color textColor = const Color(0xFF16324F),
  }) {
    return ListTile(
      onTap: onTap,
      contentPadding: EdgeInsets.zero,

      leading: Icon(
        Icons.chevron_left,
        color: Colors.grey.shade400,
      ),

      trailing: Container(
        width: 38,
        height: 38,

        decoration: BoxDecoration(
          color: iconColor == Colors.red
              ? Color(0xFFFDE9E7)
              : Color(0xFFE6F4F5),
          borderRadius: BorderRadius.circular(12),
        ),

        child: Icon(
          icon,
          color: iconColor,
          size: 19,
        ),
      ),

      title: Text(
        title,
        textAlign: TextAlign.right,
        style: TextStyle(
          color: textColor,
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  // رسالة بسيطة
  void showMessage(
      BuildContext context,
      String message,
      ) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          textDirection: TextDirection.rtl,
        ),
        backgroundColor: Color(0xFF168AAD),
      ),
    );
  }

  // نافذة تسجيل الخروج
  void showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,

      builder: (context) {
        return Directionality(
          textDirection: TextDirection.rtl,

          child: AlertDialog(
            title: Text(
              'تسجيل الخروج',
              style: TextStyle(
                color: Color(0xFF16324F),
                fontWeight: FontWeight.bold,
              ),
            ),

            content: Text(
              'هل تريد تسجيل الخروج من التطبيق؟',
              style: TextStyle(
                color: Color(0xFF6B8793),
              ),
            ),

            actions: [
              // تراجع
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },

                child: Text(
                  'تراجع',
                  style: TextStyle(
                    color: Color(0xFF6B8793),
                  ),
                ),
              ),

              // تسجيل الخروج
              TextButton(
                onPressed: () async {
                  final prefs =
                  await SharedPreferences.getInstance();

                  // تغيير حالة تسجيل الدخول
                  await prefs.setBool(
                    'is_logged_in',
                    false,
                  );

                  if (!context.mounted) return;

                  // إغلاق Dialog
                  Navigator.pop(context);

                  // الذهاب إلى Login وحذف كل الصفحات السابقة
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          loginScreen(),
                    ),
                        (route) => false,
                  );
                },

                child: Text(
                  'تسجيل الخروج',
                  style: TextStyle(
                    color: Colors.red,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}