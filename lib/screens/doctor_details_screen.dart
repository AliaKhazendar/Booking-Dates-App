import 'package:flutter/material.dart';
import '../models/doctor.dart';
import 'book_appointment_screen.dart';

class DoctorDetailsScreen extends StatelessWidget {
  final Doctor doctor;

  const DoctorDetailsScreen({super.key, required this.doctor});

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
            'تفاصيل الطبيب',
            style: TextStyle(
              color: Color(0xFF16324F),
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          // أيقونة الرجوع الصحيحة لواجهات اليمين لليسار (تشير لليمين)
          leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: const Icon(Icons.arrow_forward_ios_rounded, color: Color(0xFF16324F), size: 20),
          ),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // معلومات الطبيب الأساسية
              Container(
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: const Color(0xFFE6F4F5),
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Column(
                  children: [
                    Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: const Icon(
                        Icons.person,
                        color: Color(0xFF168AAD),
                        size: 52,
                      ),
                    ),
                    const SizedBox(height: 15),
                    Text(
                      doctor.name,
                      style: const TextStyle(
                        color: Color(0xFF16324F),
                        fontSize: 23,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      doctor.specialty,
                      style: const TextStyle(
                        color: Color(0xFF168AAD),
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.star, color: Colors.amber, size: 18),
                        const SizedBox(width: 4),
                        Text(
                          doctor.rating,
                          style: const TextStyle(
                            color: Color(0xFF16324F),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Text(
                          doctor.experience,
                          style: const TextStyle(
                            color: Color(0xFF6B8793),
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 18),

              // معلومات العيادة (الأيقونة أولاً ثم النصوص بجانبها مباشرة من اليمين)
              Container(
                padding: const EdgeInsets.all(17),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: const Color(0xFFD7E9EC)),
                ),
                child: Column(
                  children: [
                    informationRow(
                      icon: Icons.location_on_outlined,
                      title: 'العيادة',
                      value: doctor.clinic,
                    ),
                    const SizedBox(height: 15),
                    informationRow(
                      icon: Icons.access_time,
                      title: 'أوقات العمل',
                      value: 'من 9:00 صباحًا حتى 5:00 مساءً',
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              const Text(
                'نبذة عن الطبيب',
                style: TextStyle(
                  color: Color(0xFF16324F),
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              Text(
                doctor.description,
                style: const TextStyle(
                  color: Color(0xFF6B8793),
                  fontSize: 14,
                  height: 1.7,
                ),
              ),

              const SizedBox(height: 25),

              const Text(
                'الأوقات المتاحة اليوم',
                style: TextStyle(
                  color: Color(0xFF16324F),
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              // تبدأ الأوقات من اليمين بشكل طبيعي
              Wrap(
                alignment: WrapAlignment.start,
                spacing: 9,
                runSpacing: 9,
                children: [
                  availableTime('09:00 ص'),
                  availableTime('10:30 ص'),
                  availableTime('01:00 م'),
                  availableTime('03:30 م'),
                ],
              ),

              const SizedBox(height: 28),

              SizedBox(
                height: 53,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            BookAppointmentScreen(doctor: doctor),
                      ),
                    );
                  },
                  icon: const Icon(Icons.calendar_month, color: Colors.white),
                  label: const Text(
                    'اختيار موعد',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF168AAD),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(17),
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

  Widget informationRow({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: const Color(0xFFE6F4F5),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: const Color(0xFF168AAD), size: 22),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(color: Color(0xFF6B8793), fontSize: 12),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: const TextStyle(
                  color: Color(0xFF16324F),
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget availableTime(String time) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
      decoration: BoxDecoration(
        color: const Color(0xFFE6F4F5),
        borderRadius: BorderRadius.circular(13),
      ),
      child: Text(
        time,
        style: const TextStyle(
          color: Color(0xFF168AAD),
          fontWeight: FontWeight.bold,
          fontSize: 13,
        ),
      ),
    );
  }
}