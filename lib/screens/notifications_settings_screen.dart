import 'package:flutter/material.dart';

class NotificationsSettingsScreen extends StatefulWidget {
  const NotificationsSettingsScreen({super.key});

  @override
  State<NotificationsSettingsScreen> createState() =>
      _NotificationsSettingsScreenState();
}

class _NotificationsSettingsScreenState
    extends State<NotificationsSettingsScreen> {
  bool appointmentReminders = true;
  bool doctorUpdates = true;
  bool offersAndPromotions = false;
  bool appSounds = true;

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
            'الإشعارات والتنبيهات',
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
            Material(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              clipBehavior: Clip.antiAlias,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: const Color(0xFFD7E9EC)),
                ),
                child: Column(
                  children: [
                    _buildSwitchTile(
                      title: 'تذكير بالمواعيد',
                      subtitle: 'إشعار مسبق قبل موعدك بساعتين',
                      value: appointmentReminders,
                      onChanged: (val) => setState(() => appointmentReminders = val),
                    ),
                    const Divider(height: 1, color: Color(0xFFF0F5F6)),
                    _buildSwitchTile(
                      title: 'تحديثات الأطباء',
                      subtitle: 'تنبيهك بأي تأخير أو تأكيد على الموعد',
                      value: doctorUpdates,
                      onChanged: (val) => setState(() => doctorUpdates = val),
                    ),
                    const Divider(height: 1, color: Color(0xFFF0F5F6)),
                    _buildSwitchTile(
                      title: 'العروض الطبية والخدمات',
                      subtitle: 'استلام جديد الاستشارات الطبية والخصومات',
                      value: offersAndPromotions,
                      onChanged: (val) => setState(() => offersAndPromotions = val),
                    ),
                    const Divider(height: 1, color: Color(0xFFF0F5F6)),
                    _buildSwitchTile(
                      title: 'أصوات التنبيه',
                      subtitle: 'تشغيل نغمة التطبيق عند وصول إشعار',
                      value: appSounds,
                      onChanged: (val) => setState(() => appSounds = val),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSwitchTile({
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return SwitchListTile.adaptive(
      value: value,
      onChanged: onChanged,
      activeTrackColor: const Color(0xFF168AAD),
      title: Text(
        title,
        style: const TextStyle(
          color: Color(0xFF16324F),
          fontWeight: FontWeight.w600,
          fontSize: 14,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: const TextStyle(color: Color(0xFF6B8793), fontSize: 12),
      ),
    );
  }
}