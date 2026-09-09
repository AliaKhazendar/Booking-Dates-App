import 'package:booking_dates/utils/arabic_date_formatter.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('builds booking dates from the supplied current date', () {
    final dates = buildBookingDateOptions(DateTime(2026, 9, 5));

    expect(dates, hasLength(3));
    expect(dates[0].dayLabel, 'اليوم');
    expect(dates[0].displayDate, '5 سبتمبر');
    expect(dates[0].storageValue, '2026-09-05');
    expect(dates[1].dayLabel, 'الأحد');
    expect(dates[2].dayLabel, 'الاثنين');
  });

  test('formats stored ISO dates while preserving legacy display values', () {
    expect(formatStoredAppointmentDate('2026-09-05'), '5 سبتمبر');
    expect(formatStoredAppointmentDate('21 أغسطس'), '21 أغسطس');
  });
}
