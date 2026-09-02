import 'package:flutter/material.dart';
import '../models/appointment.dart';
import '../database/database_helper.dart';

class myAppointmentsScreen extends StatefulWidget {
  myAppointmentsScreen({Key? key}) : super(key: key);

  @override
  State<myAppointmentsScreen> createState() =>
      _myAppointmentsScreenState();
}

class _myAppointmentsScreenState
    extends State<myAppointmentsScreen> {
  // List<Appointment> appointments = [
  //   Appointment(
  //     id: '1',
  //     doctorName: 'د. ليان خليل',
  //     specialty: 'طب الأسرة',
  //     date: '21 أغسطس',
  //     time: '10:30 ص',
  //     status: 'قادم',
  //   ),
  //   Appointment(
  //     id: '2',
  //     doctorName: 'د. سامر حداد',
  //     specialty: 'أمراض القلب',
  //     date: '25 أغسطس',
  //     time: '01:00 م',
  //     status: 'قادم',
  //   ),
  // ];
  List<Appointment> appointments = [];

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadAppointments();
  }

  Future<void> loadAppointments() async {
    final savedAppointments =
    await DatabaseHelper.instance.getAppointments();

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
            title: Text(
              'إلغاء الموعد',
              style: TextStyle(
                color: Color(0xFF16324F),
                fontWeight: FontWeight.bold,
              ),
            ),
            content: Text(
              'هل أنت متأكد من رغبتك في إلغاء هذا الموعد؟',
              style: TextStyle(
                color: Color(0xFF6B8793),
              ),
            ),
            actions: [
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
              TextButton(
                onPressed: () async {
                  final appointmentId =
                      appointments[index].id;

                  await DatabaseHelper.instance
                      .deleteAppointment(appointmentId);

                  if (!mounted) return;

                  setState(() {
                    appointments.removeAt(index);
                  });

                  Navigator.pop(context);

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'تم إلغاء الموعد بنجاح',
                        textDirection: TextDirection.rtl,
                      ),
                      backgroundColor: Color(0xFF168AAD),
                    ),
                  );
                },
                child: Text(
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
        backgroundColor: Color(0xFFF6FBFC),
        appBar: AppBar(
          backgroundColor: Color(0xFFF6FBFC),
          elevation: 0,
          centerTitle: true,
          title: Text(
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
            icon: Icon(
              Icons.arrow_forward,
              color: Color(0xFF16324F),
            ),
          ),
        ),
        body: isLoading
            ? Center(
          child: CircularProgressIndicator(
            color: Color(0xFF168AAD),
          ),
        )
            : appointments.isEmpty
            ? emptyAppointments()
            : ListView.builder(
          padding: EdgeInsets.all(20),
          itemCount: appointments.length,
          itemBuilder: (context, index) {
            return appointmentCard(
              appointments[index],
              index,
            );
          },
        ),
      ),
    );
  }

  Widget appointmentCard(
      Appointment appointment,
      int index,
      ) {
    return Container(
      margin: EdgeInsets.only(bottom: 13),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Color(0xFFD7E9EC),
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: Color(0xFFE6F4F5),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Icon(
                  Icons.person,
                  color: Color(0xFF168AAD),
                  size: 26,
                ),
              ),
              SizedBox(width: 11),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      appointment.doctorName,
                      style: TextStyle(
                        color: Color(0xFF16324F),
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      appointment.specialty,
                      style: TextStyle(
                        color: Color(0xFF6B8793),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Color(0xFFE6F4F5),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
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
          SizedBox(height: 15),
          Divider(
            color: Color(0xFFD7E9EC),
          ),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              appointmentInfo(
                icon: Icons.access_time,
                value: appointment.time,
              ),
              appointmentInfo(
                icon: Icons.calendar_month,
                value: appointment.date,
              ),
            ],
          ),
          SizedBox(height: 13),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () {
                cancelAppointment(index);
              },
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.red,
                side: BorderSide(
                  color: Colors.red,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(13),
                ),
              ),
              child: Text(
                'إلغاء الموعد',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget appointmentInfo({
    required IconData icon,
    required String value,
  }) {
    return Row(
      children: [
        Icon(
          icon,
          color: Color(0xFF168AAD),
          size: 17,
        ),
        SizedBox(width: 6),
        Text(
          value,
          style: TextStyle(
            color: Color(0xFF16324F),
            fontSize: 13,
          ),
        ),
      ],
    );
  }

  Widget emptyAppointments() {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                color: Color(0xFFE6F4F5),
                borderRadius: BorderRadius.circular(22),
              ),
              child: Icon(
                Icons.calendar_month,
                color: Color(0xFF168AAD),
                size: 32,
              ),
            ),
            SizedBox(height: 15),
            Text(
              'لا توجد مواعيد بعد',
              style: TextStyle(
                color: Color(0xFF16324F),
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'احجز موعدك الأول مع طبيب موثوق.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color(0xFF6B8793),
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}