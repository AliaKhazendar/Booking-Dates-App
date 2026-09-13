import 'package:flutter/material.dart';

class HelpAndSupportScreen extends StatelessWidget {
  const HelpAndSupportScreen({super.key});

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
            'المساعدة والدعم',
            style: TextStyle(
              color: Color(0xFF16324F),
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          leading: IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.arrow_back_ios, color: Color(0xFF16324F)),
          ),
        ),
        body: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            // بطاقة التواصل السريع
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF168AAD), Color(0xFF1A759F)],
                  begin: Alignment.topRight,
                  end: Alignment.bottomLeft,
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'نحن هنا لمساعدتك دائماً',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'فريق الدعم الفني جاهز للإجابة على استفساراتك وتسهيل حجز مواعيدك.',
                    style: TextStyle(color: Color(0xFFD9F0F0), fontSize: 13),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),

            const Text(
              'قنوات التواصل المباشر',
              style: TextStyle(
                color: Color(0xFF16324F),
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),

            Row(
              children: [
                _buildContactBox(
                  icon: Icons.chat_bubble_outline,
                  label: 'واتساب',
                  color: const Color(0xFF25D366),
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('فتح الدردشة عبر واتساب...')),
                    );
                  },
                ),
                const SizedBox(width: 12),
                _buildContactBox(
                  icon: Icons.email_outlined,
                  label: 'البريد',
                  color: const Color(0xFF168AAD),
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('جاري فتح البريد الإلكتروني للدعم...')),
                    );
                  },
                ),
                const SizedBox(width: 12),
                _buildContactBox(
                  icon: Icons.phone_in_talk_outlined,
                  label: 'اتصال',
                  color: const Color(0xFF52B69A),
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('الاتصال بالرقم المجاني للدعم...')),
                    );
                  },
                ),
              ],
            ),

            const SizedBox(height: 25),

            const Text(
              'الأسئلة الأكثر شيوعاً',
              style: TextStyle(
                color: Color(0xFF16324F),
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),

            _buildFaqTile(
              title: 'كيف يمكنني إلغاء أو تغيير موعدي؟',
              content:
              'يمكنك الانتقال إلى شاشة "مواعيدي" من الشريط السفلي، واختيار الموعد المطلوب ثم الضغط على خيار "إلغاء الموعد" أو "تعديل الموعد".',
            ),
            _buildFaqTile(
              title: 'هل الحجز عبر التطبيق مجاني؟',
              content:
              'نعم، خدمة حجز المواعيد عبر تطبيق موعدي مجانية تماماً، ويتم دفع رسوم الكشفية داخل العيادة فقط.',
            ),
            _buildFaqTile(
              title: 'ماذا أفعل إذا تأخر الطبيب عن الموعد؟',
              content:
              'يمكنك إشعار قسم الاستقبال بالعيادة مباشرة عبر زر التنبيه في تفاصيل الحجز أو التواصل مع الدعم الفني لمتابعة الحالة.',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContactBox({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFFD7E9EC)),
            ),
            child: Column(
              children: [
                Icon(icon, color: color, size: 26),
                const SizedBox(height: 6),
                Text(
                  label,
                  style: const TextStyle(
                    color: Color(0xFF16324F),
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFaqTile({required String title, required String content}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFD7E9EC)),
      ),
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        clipBehavior: Clip.antiAlias,
        child: ExpansionTile(
          shape: const Border(),
          title: Text(
            title,
            style: const TextStyle(
              color: Color(0xFF16324F),
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
          ),
          childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
          children: [
            Text(
              content,
              style: const TextStyle(
                color: Color(0xFF6B8793),
                fontSize: 13,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}