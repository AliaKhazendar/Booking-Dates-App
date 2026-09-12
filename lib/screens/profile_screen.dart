import 'package:flutter/material.dart';

import '../services/local_auth_service.dart';
import 'help_and_support_screen.dart';
import 'login_screen.dart';
import 'notifications_settings_screen.dart';
import 'personal_info_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String userName = '';
  String userEmail = '';

  @override
  void initState() {
    super.initState();
    loadUserData();
  }

  Future<void> loadUserData() async {
    final profile = await LocalAuthService.instance.getProfile();

    if (!mounted) return;

    setState(() {
      userName = profile.name;
      userEmail = profile.email;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFF6FBFC),
        appBar: AppBar(
          backgroundColor: const Color(0xFFF6FBFC),
          elevation: 0,
          centerTitle: true,
          title: const Text(
            'حسابي',
            style: TextStyle(
              color: Color(0xFF16324F),
              fontSize: 21,
              fontWeight: FontWeight.bold,
            ),
          ),
          leading: IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.arrow_back, color: Color(0xFF16324F)),
          ),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // بطاقة المستخدم - تم تعديل المحاذاة ليكون الكلام بجانب الأيقونة
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFF168AAD),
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
                      child: const Icon(
                        Icons.person,
                        color: Color(0xFF168AAD),
                        size: 38,
                      ),
                    ),
                    const SizedBox(width: 14),

                    // بيانات المستخدم بجانب الأيقونة مباشرة
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'مرحبًا بك،',
                            style: TextStyle(
                              color: Color(0xFFD9F0F0),
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            userName.isEmpty ? 'زائر موعدي' : userName,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 19,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            userEmail.isEmpty ? 'user@moedi.com' : userEmail,
                            style: const TextStyle(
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

              const SizedBox(height: 22),

              // الإحصائيات
              Container(
                padding: const EdgeInsets.symmetric(vertical: 20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: const Color(0xFFD7E9EC)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    statisticItem(number: '2', title: 'مواعيد قادمة'),
                    Container(width: 1, height: 38, color: const Color(0xFFD7E9EC)),
                    statisticItem(number: '5', title: 'إجمالي المواعيد'),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              const Text(
                'إعدادات الحساب',
                style: TextStyle(
                  color: Color(0xFF16324F),
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              // خيارات الإعدادات مع ربط الصفحات الجديدة
              Material(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                clipBehavior: Clip.antiAlias,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: const Color(0xFFD7E9EC)),
                  ),
                  child: Column(
                    children: [
                      profileOption(
                        icon: Icons.person_outline,
                        title: 'المعلومات الشخصية',
                        onTap: () async {
                          await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => PersonalInfoScreen(
                                initialName: userName,
                                initialEmail: userEmail,
                              ),
                            ),
                          );
                          loadUserData(); // إعادة تحميل البيانات في حال تم التعديل
                        },
                      ),
                      const Divider(height: 1, color: Color(0xFFF0F5F6)),
                      profileOption(
                        icon: Icons.notifications_none,
                        title: 'الإشعارات والتنبيهات',
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                              const NotificationsSettingsScreen(),
                            ),
                          );
                        },
                      ),
                      const Divider(height: 1, color: Color(0xFFF0F5F6)),
                      profileOption(
                        icon: Icons.help_outline,
                        title: 'المساعدة والدعم',
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const HelpAndSupportScreen(),
                            ),
                          );
                        },
                      ),
                      const Divider(height: 1, color: Color(0xFFF0F5F6)),
                      profileOption(
                        icon: Icons.logout,
                        title: 'تسجيل الخروج',
                        iconColor: Colors.red,
                        textColor: Colors.red,
                        onTap: () => showLogoutDialog(context),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 30),

              const Text(
                'موعدي • الإصدار التجريبي 1.0',
                textAlign: TextAlign.center,
                style: TextStyle(color: Color(0xFF6B8793), fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget statisticItem({required String number, required String title}) {
    return Column(
      children: [
        Text(
          number,
          style: const TextStyle(
            color: Color(0xFF16324F),
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 5),
        Text(title, style: const TextStyle(color: Color(0xFF6B8793), fontSize: 12)),
      ],
    );
  }

  Widget profileOption({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    Color iconColor = const Color(0xFF168AAD),
    Color textColor = const Color(0xFF16324F),
  }) {
    return ListTile(
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
      trailing: const Icon(Icons.chevron_left, color: Color(0xFF9EACB2)),
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: iconColor == Colors.red
              ? const Color(0xFFFDE9E7)
              : const Color(0xFFE6F4F5),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: iconColor, size: 20),
      ),
      title: Text(
        title,
        style: TextStyle(
          color: textColor,
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  void showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: AlertDialog(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
            title: const Text(
              'تسجيل الخروج',
              style: TextStyle(
                color: Color(0xFF16324F),
                fontWeight: FontWeight.bold,
              ),
            ),
            content: const Text(
              'هل أنت متأكد من رغبتك في تسجيل الخروج من التطبيق؟',
              style: TextStyle(color: Color(0xFF6B8793)),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('إلغاء', style: TextStyle(color: Color(0xFF6B8793))),
              ),
              ElevatedButton(
                onPressed: () async {
                  await LocalAuthService.instance.logout();
                  if (!context.mounted) return;
                  Navigator.pop(context);
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => const LoginScreen()),
                        (route) => false,
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  elevation: 0,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                child: const Text('تسجيل الخروج', style: TextStyle(color: Colors.white)),
              ),
            ],
          ),
        );
      },
    );
  }
}