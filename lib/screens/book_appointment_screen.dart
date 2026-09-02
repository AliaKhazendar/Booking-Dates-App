import 'package:flutter/material.dart';
import '../models/doctor.dart';
import '../database/database_helper.dart';
import '../models/appointment.dart';

class bookAppointmentScreen extends StatefulWidget {
  final Doctor doctor;

  bookAppointmentScreen({
    Key? key,
    required this.doctor,
  }) : super(key: key);

  @override
  State<bookAppointmentScreen> createState() =>
      _bookAppointmentScreenState();
}

class _bookAppointmentScreenState
    extends State<bookAppointmentScreen> {
  int selectedDate = 0;
  String selectedTime = '09:00 ص';

  List<Map<String, String>> dates = [
    {
      'day': 'اليوم',
      'date': '21 أغسطس',
    },
    {
      'day': 'السبت',
      'date': '22 أغسطس',
    },
    {
      'day': 'الأحد',
      'date': '23 أغسطس',
    },
  ];

  List<String> times = [
    '09:00 ص',
    '10:30 ص',
    '01:00 م',
    '03:30 م',
  ];

  Future<void> confirmBooking() async {
    final appointment = Appointment(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      doctorName: widget.doctor.name,
      specialty: widget.doctor.specialty,
      date: dates[selectedDate]['date']!,
      time: selectedTime,
      status: 'قادم',
    );

    await DatabaseHelper.instance.insertAppointment(
      appointment,
    );
    showDialog(
      context: context,
      builder: (context) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: AlertDialog(
            title: Text(
              'تم تأكيد الموعد',
              style: TextStyle(
                color: Color(0xFF16324F),
                fontWeight: FontWeight.bold,
              ),
            ),
            content: Text(
              'تم حجز موعدك مع ${widget.doctor.name} بتاريخ '
                  '${dates[selectedDate]['date']} الساعة $selectedTime',
              style: TextStyle(
                color: Color(0xFF6B8793),
                height: 1.6,
              ),
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  Navigator.pop(context);
                  Navigator.pop(context);
                },
                child: Text(
                  'عرض مواعيدي',
                  style: TextStyle(
                    color: Color(0xFF168AAD),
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
            'حجز موعد',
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
              // معلومات الطبيب
              Container(
                padding: EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: Color(0xFFD7E9EC),
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 58,
                      height: 58,
                      decoration: BoxDecoration(
                        color: Color(0xFFE6F4F5),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Icon(
                        Icons.person,
                        color: Color(0xFF168AAD),
                        size: 30,
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            widget.doctor.name,
                            style: TextStyle(
                              color: Color(0xFF16324F),
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            widget.doctor.specialty,
                            style: TextStyle(
                              color: Color(0xFF168AAD),
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 25),

              Text(
                'اختر اليوم',
                textAlign: TextAlign.right,
                style: TextStyle(
                  color: Color(0xFF16324F),
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 12),

              Row(
                children: List.generate(
                  dates.length,
                      (index) {
                    final isSelected = selectedDate == index;

                    return Expanded(
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedDate = index;
                          });
                        },
                        child: Container(
                          margin: EdgeInsets.only(
                            left: index == 0 ? 0 : 5,
                            right: index == dates.length - 1 ? 0 : 5,
                          ),
                          padding: EdgeInsets.symmetric(
                            vertical: 15,
                          ),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? Color(0xFF168AAD)
                                : Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: isSelected
                                  ? Color(0xFF168AAD)
                                  : Color(0xFFD7E9EC),
                            ),
                          ),
                          child: Column(
                            children: [
                              Text(
                                dates[index]['day']!,
                                style: TextStyle(
                                  color: isSelected
                                      ? Color(0xFFD9F0F0)
                                      : Color(0xFF6B8793),
                                  fontSize: 12,
                                ),
                              ),
                              SizedBox(height: 6),
                              Text(
                                dates[index]['date']!,
                                style: TextStyle(
                                  color: isSelected
                                      ? Colors.white
                                      : Color(0xFF16324F),
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),

              SizedBox(height: 25),

              Text(
                'اختر الوقت',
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
                spacing: 10,
                runSpacing: 10,
                children: times.map((time) {
                  final isSelected = selectedTime == time;

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedTime = time;
                      });
                    },
                    child: Container(
                      width: 100,
                      padding: EdgeInsets.symmetric(
                        vertical: 13,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? Color(0xFFE6F4F5)
                            : Colors.white,
                        borderRadius: BorderRadius.circular(13),
                        border: Border.all(
                          color: isSelected
                              ? Color(0xFF168AAD)
                              : Color(0xFFD7E9EC),
                        ),
                      ),
                      child: Text(
                        time,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: isSelected
                              ? Color(0xFF168AAD)
                              : Color(0xFF16324F),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),

              SizedBox(height: 25),

              // ملخص الحجز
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
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'ملخص الحجز',
                      textAlign: TextAlign.right,
                      style: TextStyle(
                        color: Color(0xFF16324F),
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 15),
                    summaryRow(
                      title: 'التاريخ',
                      value: dates[selectedDate]['date']!,
                    ),
                    SizedBox(height: 12),
                    summaryRow(
                      title: 'الوقت',
                      value: selectedTime,
                    ),
                    SizedBox(height: 12),
                    summaryRow(
                      title: 'نوع الزيارة',
                      value: 'استشارة طبية',
                    ),
                  ],
                ),
              ),

              SizedBox(height: 20),

              SizedBox(
                height: 53,
                child: ElevatedButton.icon(
                  onPressed: confirmBooking,
                  icon: Icon(
                    Icons.check,
                    color: Colors.white,
                  ),
                  label: Text(
                    'تأكيد الحجز',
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

  Widget summaryRow({
    required String title,
    required String value,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          value,
          style: TextStyle(
            color: Color(0xFF168AAD),
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          title,
          style: TextStyle(
            color: Color(0xFF6B8793),
            fontSize: 13,
          ),
        ),
      ],
    );
  }
}