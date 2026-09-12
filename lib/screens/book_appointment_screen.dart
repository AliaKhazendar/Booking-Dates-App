import 'package:flutter/material.dart';
import '../database/database_helper.dart';
import '../models/appointment.dart';
import '../models/doctor.dart';
import '../utils/arabic_date_formatter.dart';

class BookAppointmentScreen extends StatefulWidget {
  final Doctor doctor;

  const BookAppointmentScreen({super.key, required this.doctor});

  @override
  State<BookAppointmentScreen> createState() => _BookAppointmentScreenState();
}

class _BookAppointmentScreenState extends State<BookAppointmentScreen> {
  int selectedDate = 0;
  String selectedTime = '09:00 ص';

  late final List<BookingDateOption> dates;

  final List<String> times = ['09:00 ص', '10:30 ص', '01:00 م', '03:30 م'];

  @override
  void initState() {
    super.initState();
    dates = buildBookingDateOptions(DateTime.now());
  }

  Future<void> confirmBooking() async {
    final appointment = Appointment(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      doctorName: widget.doctor.name,
      specialty: widget.doctor.specialty,
      date: dates[selectedDate].storageValue,
      time: selectedTime,
      status: 'قادم',
    );

    await DatabaseHelper.instance.insertAppointment(appointment);

    if (!mounted) return;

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
              'تم تأكيد الموعد',
              style: TextStyle(
                color: Color(0xFF16324F),
                fontWeight: FontWeight.bold,
              ),
            ),
            content: Text(
              'تم حجز موعدك مع ${widget.doctor.name} بتاريخ '
                  '${dates[selectedDate].displayDate} الساعة $selectedTime',
              style: const TextStyle(color: Color(0xFF6B8793), height: 1.6),
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  Navigator.pop(context);
                  Navigator.pop(context);
                },
                child: const Text(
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
        backgroundColor: const Color(0xFFF6FBFC),
        appBar: AppBar(
          backgroundColor: const Color(0xFFF6FBFC),
          elevation: 0,
          centerTitle: true,
          title: const Text(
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
            icon: const Icon(
              Icons.arrow_forward_ios_rounded,
              color: Color(0xFF16324F),
              size: 20,
            ),
          ),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // معلومات الطبيب: الأيقونة يمين والاسم والتخصص بجانبها مباشرة
              Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: const Color(0xFFD7E9EC)),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 58,
                      height: 58,
                      decoration: BoxDecoration(
                        color: const Color(0xFFE6F4F5),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: const Icon(
                        Icons.person,
                        color: Color(0xFF168AAD),
                        size: 30,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.doctor.name,
                            style: const TextStyle(
                              color: Color(0xFF16324F),
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            widget.doctor.specialty,
                            style: const TextStyle(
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

              const SizedBox(height: 25),

              const Text(
                'اختر اليوم',
                style: TextStyle(
                  color: Color(0xFF16324F),
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              Row(
                children: List.generate(dates.length, (index) {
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
                          left: index == dates.length - 1 ? 0 : 5,
                          right: index == 0 ? 0 : 5,
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? const Color(0xFF168AAD)
                              : Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: isSelected
                                ? const Color(0xFF168AAD)
                                : const Color(0xFFD7E9EC),
                          ),
                        ),
                        child: Column(
                          children: [
                            Text(
                              dates[index].dayLabel,
                              style: TextStyle(
                                color: isSelected
                                    ? const Color(0xFFD9F0F0)
                                    : const Color(0xFF6B8793),
                                fontSize: 12,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              dates[index].displayDate,
                              style: TextStyle(
                                color: isSelected
                                    ? Colors.white
                                    : const Color(0xFF16324F),
                                fontWeight: FontWeight.bold,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }),
              ),

              const SizedBox(height: 25),

              const Text(
                'اختر الوقت',
                style: TextStyle(
                  color: Color(0xFF16324F),
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              // الأوقات تبدأ من بداية السطر على اليمين
              Wrap(
                alignment: WrapAlignment.start,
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
                      padding: const EdgeInsets.symmetric(vertical: 13),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? const Color(0xFFE6F4F5)
                            : Colors.white,
                        borderRadius: BorderRadius.circular(13),
                        border: Border.all(
                          color: isSelected
                              ? const Color(0xFF168AAD)
                              : const Color(0xFFD7E9EC),
                        ),
                      ),
                      child: Text(
                        time,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: isSelected
                              ? const Color(0xFF168AAD)
                              : const Color(0xFF16324F),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),

              const SizedBox(height: 25),

              // ملخص الحجز: الليبل يمين والقيمة يسار
              Container(
                padding: const EdgeInsets.all(17),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: const Color(0xFFD7E9EC)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Text(
                      'ملخص الحجز',
                      style: TextStyle(
                        color: Color(0xFF16324F),
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 15),
                    summaryRow(
                      title: 'التاريخ',
                      value: dates[selectedDate].displayDate,
                    ),
                    const SizedBox(height: 12),
                    summaryRow(title: 'الوقت', value: selectedTime),
                    const SizedBox(height: 12),
                    summaryRow(title: 'نوع الزيارة', value: 'استشارة طبية'),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              SizedBox(
                height: 53,
                child: ElevatedButton.icon(
                  onPressed: confirmBooking,
                  icon: const Icon(Icons.check, color: Colors.white),
                  label: const Text(
                    'تأكيد الحجز',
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

  Widget summaryRow({required String title, required String value}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(color: Color(0xFF6B8793), fontSize: 13),
        ),
        Text(
          value,
          style: const TextStyle(
            color: Color(0xFF168AAD),
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}