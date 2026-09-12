import 'package:flutter/material.dart';
import '../database/database_helper.dart';
import '../models/appointment.dart';
import '../utils/arabic_date_formatter.dart';

class MyAppointmentsScreen extends StatefulWidget {
  const MyAppointmentsScreen({super.key});

  @override
  State<MyAppointmentsScreen> createState() => _MyAppointmentsScreenState();
}

class _MyAppointmentsScreenState extends State<MyAppointmentsScreen> {
  List<Appointment> appointments = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadAppointments();
  }

  Future<void> loadAppointments() async {
    final savedAppointments = await DatabaseHelper.instance.getAppointments();

    if (!mounted) return;

    setState(() {
      appointments = savedAppointments;
      isLoading = false;
    });
  }

  void cancelAppointment(int index) {
    showDialog(
      context: context,
      builder: (context) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
            title: const Text(
              'إلغاء الموعد',
              style: TextStyle(
                color: Color(0xFF16324F),
                fontWeight: FontWeight.bold,
              ),
            ),
            content: const Text(
              'هل أنت متأكد من رغبتك في إلغاء هذا الموعد؟',
              style: TextStyle(color: Color(0xFF6B8793)),
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text(
                  'تراجع',
                  style: TextStyle(color: Color(0xFF6B8793)),
                ),
              ),
              TextButton(
                onPressed: () async {
                  final navigator = Navigator.of(context);
                  final messenger = ScaffoldMessenger.of(this.context);
                  final appointmentId = appointments[index].id;

                  await DatabaseHelper.instance.deleteAppointment(
                    appointmentId,
                  );

                  if (!mounted) return;

                  setState(() {
                    appointments.removeAt(index);
                  });

                  navigator.pop();

                  messenger.showSnackBar(
                    const SnackBar(
                      content: Text(
                        'تم إلغاء الموعد بنجاح',
                        textDirection: TextDirection.rtl,
                      ),
                      backgroundColor: Color(0xFF168AAD),
                    ),
                  );
                },
                child: const Text(
                  'إلغاء الموعد',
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
            'مواعيدي',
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
            icon: const Icon(
              Icons.arrow_forward_ios_rounded,
              color: Color(0xFF16324F),
              size: 20,
            ),
          ),
        ),
        body: isLoading
            ? const Center(
          child: CircularProgressIndicator(color: Color(0xFF168AAD)),
        )
            : appointments.isEmpty
            ? emptyAppointments()
            : ListView.builder(
          padding: const EdgeInsets.all(20),
          itemCount: appointments.length,
          itemBuilder: (context, index) {
            return appointmentCard(appointments[index], index);
          },
        ),
      ),
    );
  }

  Widget appointmentCard(Appointment appointment, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 13),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFD7E9EC)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              // أيقونة الطبيب على اليمين
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: const Color(0xFFE6F4F5),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: const Icon(Icons.person, color: Color(0xFF168AAD), size: 26),
              ),
              const SizedBox(width: 12),

              // النصوص بجانب الأيقونة مباشرة دون تباعد
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      appointment.doctorName,
                      style: const TextStyle(
                        color: Color(0xFF16324F),
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      appointment.specialty,
                      style: const TextStyle(
                        color: Color(0xFF6B8793),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),

              // شارة الحالة في نهاية السطر على اليسار
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0xFFE6F4F5),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  'قادم',
                  style: TextStyle(
                    color: Color(0xFF168AAD),
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          const Divider(color: Color(0xFFD7E9EC)),
          const SizedBox(height: 10),

          // تفاصيل التاريخ والوقت
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              appointmentInfo(
                icon: Icons.calendar_month_outlined,
                value: formatStoredAppointmentDate(appointment.date),
              ),
              appointmentInfo(
                icon: Icons.access_time_outlined,
                value: appointment.time,
              ),
            ],
          ),
          const SizedBox(height: 14),

          // زر إلغاء الموعد
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () {
                cancelAppointment(index);
              },
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.red,
                side: const BorderSide(color: Colors.red),
                padding: const EdgeInsets.symmetric(vertical: 11),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(13),
                ),
              ),
              child: const Text(
                'إلغاء الموعد',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget appointmentInfo({required IconData icon, required String value}) {
    return Row(
      children: [
        Icon(icon, color: const Color(0xFF168AAD), size: 18),
        const SizedBox(width: 6),
        Text(
          value,
          style: const TextStyle(color: Color(0xFF16324F), fontSize: 13),
        ),
      ],
    );
  }

  Widget emptyAppointments() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                color: const Color(0xFFE6F4F5),
                borderRadius: BorderRadius.circular(22),
              ),
              child: const Icon(
                Icons.calendar_month,
                color: Color(0xFF168AAD),
                size: 32,
              ),
            ),
            const SizedBox(height: 15),
            const Text(
              'لا توجد مواعيد بعد',
              style: TextStyle(
                color: Color(0xFF16324F),
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'احجز موعدك الأول مع طبيب موثوق.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Color(0xFF6B8793), fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }
}