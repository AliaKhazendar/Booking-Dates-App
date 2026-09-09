const _arabicWeekdays = <String>[
  'الاثنين',
  'الثلاثاء',
  'الأربعاء',
  'الخميس',
  'الجمعة',
  'السبت',
  'الأحد',
];

const _arabicMonths = <String>[
  'يناير',
  'فبراير',
  'مارس',
  'أبريل',
  'مايو',
  'يونيو',
  'يوليو',
  'أغسطس',
  'سبتمبر',
  'أكتوبر',
  'نوفمبر',
  'ديسمبر',
];

class BookingDateOption {
  const BookingDateOption({required this.date, required this.dayLabel});

  final DateTime date;
  final String dayLabel;

  String get displayDate => formatArabicDate(date);
  String get storageValue => formatIsoDate(date);
}

List<BookingDateOption> buildBookingDateOptions(
  DateTime now, {
  int numberOfDays = 3,
}) {
  final today = DateTime(now.year, now.month, now.day);

  return List.generate(numberOfDays, (index) {
    final date = today.add(Duration(days: index));
    return BookingDateOption(
      date: date,
      dayLabel: index == 0 ? 'اليوم' : _arabicWeekdays[date.weekday - 1],
    );
  });
}

String formatArabicDate(DateTime date) {
  return '${date.day} ${_arabicMonths[date.month - 1]}';
}

String formatIsoDate(DateTime date) {
  final month = date.month.toString().padLeft(2, '0');
  final day = date.day.toString().padLeft(2, '0');
  return '${date.year}-$month-$day';
}

String formatStoredAppointmentDate(String value) {
  final parsed = DateTime.tryParse(value);
  return parsed == null ? value : formatArabicDate(parsed);
}
