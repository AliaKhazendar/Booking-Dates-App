import 'package:flutter/material.dart';
import '../models/doctor.dart';
import 'book_appointment_screen.dart';

class doctorDetailsScreen extends StatelessWidget {
  final Doctor doctor;

  doctorDetailsScreen({
    Key? key,
    required this.doctor,
  }) : super(key: key);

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
            'تفاصيل الطبيب',
            style: TextStyle(
              color: Color(0xFF16324F),
              fontSize: 20,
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
              // معلومات الطبيب الأساسية
              Container(
                padding: EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: Color(0xFFE6F4F5),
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
                      child: Icon(
                        Icons.person,
                        color: Color(0xFF168AAD),
                        size: 52,
                      ),
                    ),

                    SizedBox(height: 15),

                    Text(
                      doctor.name,
                      style: TextStyle(
                        color: Color(0xFF16324F),
                        fontSize: 23,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 5),

                    Text(
                      doctor.specialty,
                      style: TextStyle(
                        color: Color(0xFF168AAD),
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 12),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          doctor.experience,
                          style: TextStyle(
                            color: Color(0xFF6B8793),
                            fontSize: 13,
                          ),
                        ),
                        SizedBox(width: 14),
                        Icon(
                          Icons.star,
                          color: Colors.amber,
                          size: 18,
                        ),
                        SizedBox(width: 4),
                        Text(
                          doctor.rating,
                          style: TextStyle(
                            color: Color(0xFF16324F),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              SizedBox(height: 18),

              // معلومات العيادة
              Container(
                padding: EdgeInsets.all(17),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: Color(0xFFD7E9EC),
                  ),
                ),
                child: Column(
                  children: [
                    informationRow(
                      icon: Icons.location_on_outlined,
                      title: 'العيادة',
                      value: doctor.clinic,
                    ),
                    SizedBox(height: 15),
                    informationRow(
                      icon: Icons.access_time,
                      title: 'أوقات العمل',
                      value: 'من 9:00 صباحًا حتى 5:00 مساءً',
                    ),
                  ],
                ),
              ),

              SizedBox(height: 25),

              Text(
                'نبذة عن الطبيب',
                textAlign: TextAlign.right,
                style: TextStyle(
                  color: Color(0xFF16324F),
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 10),

              Text(
                doctor.description,
                textAlign: TextAlign.right,
                style: TextStyle(
                  color: Color(0xFF6B8793),
                  fontSize: 14,
                  height: 1.7,
                ),
              ),

              SizedBox(height: 25),

              Text(
                'الأوقات المتاحة اليوم',
                textAlign: TextAlign.right,
                style: TextStyle(
                  color: Color(0xFF16324F),
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 12),

              Wrap(
                alignment: WrapAlignment.end,
                spacing: 9,
                runSpacing: 9,
                children: [
                  availableTime('09:00 ص'),
                  availableTime('10:30 ص'),
                  availableTime('01:00 م'),
                  availableTime('03:30 م'),
                ],
              ),

              SizedBox(height: 28),

              SizedBox(
                height: 53,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => bookAppointmentScreen(
                          doctor: doctor,
                        ),
                      ),
                    );
                  },
                  icon: Icon(
                    Icons.calendar_month,
                    color: Colors.white,
                  ),
                  label: Text(
                    'اختيار موعد',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF168AAD),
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
      children: [
        Icon(
          icon,
          color: Color(0xFF168AAD),
          size: 21,
        ),
        SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                title,
                style: TextStyle(
                  color: Color(0xFF6B8793),
                  fontSize: 12,
                ),
              ),
              SizedBox(height: 3),
              Text(
                value,
                textAlign: TextAlign.right,
                style: TextStyle(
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
      padding: EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 11,
      ),
      decoration: BoxDecoration(
        color: Color(0xFFE6F4F5),
        borderRadius: BorderRadius.circular(13),
      ),
      child: Text(
        time,
        style: TextStyle(
          color: Color(0xFF168AAD),
          fontWeight: FontWeight.bold,
          fontSize: 13,
        ),
      ),
    );
  }
}