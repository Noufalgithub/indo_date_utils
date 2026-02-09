import 'package:flutter_test/flutter_test.dart';
import 'package:indo_date_utils/indo_date_utils.dart';

void main() {
  group('Indonesian Date Formatting', () {
    test('formats date to Indonesian long format', () {
      final date = DateTime(2026, 2, 5); // Thursday
      expect(date.toIndoDate(), 'Kamis, 5 Februari 2026');
    });

    test('formats date to Indonesian short format', () {
      final date = DateTime(2026, 2, 5);
      expect(date.toIndoDateShort(), '5 Feb 2026');
    });

    test('formats date with custom pattern', () {
      final date = DateTime(2026, 2, 5);
      expect(
        date.toIndoDateCustom('DDDD, D MMMM YYYY'),
        'Kamis, 5 Februari 2026',
      );
      expect(date.toIndoDateCustom('D/M/YYYY'), '5/2/2026');
      expect(date.toIndoDateCustom('DD-MM-YY'), '05-02-26');
    });

    test('formats all day names correctly', () {
      // Monday to Sunday
      expect(DateTime(2026, 2, 2).toIndoDate(), 'Senin, 2 Februari 2026');
      expect(DateTime(2026, 2, 3).toIndoDate(), 'Selasa, 3 Februari 2026');
      expect(DateTime(2026, 2, 4).toIndoDate(), 'Rabu, 4 Februari 2026');
      expect(DateTime(2026, 2, 5).toIndoDate(), 'Kamis, 5 Februari 2026');
      expect(DateTime(2026, 2, 6).toIndoDate(), 'Jumat, 6 Februari 2026');
      expect(DateTime(2026, 2, 7).toIndoDate(), 'Sabtu, 7 Februari 2026');
      expect(DateTime(2026, 2, 8).toIndoDate(), 'Minggu, 8 Februari 2026');
    });

    test('formats all month names correctly', () {
      for (var month = 1; month <= 12; month++) {
        final date = DateTime(2026, month, 15);
        final formatted = date.toIndoDate();
        expect(formatted, contains(indoMonthNames[month - 1]));
      }
    });
  });

  group('Relative Time Formatting', () {
    test('formats "baru saja" for recent times', () {
      final now = DateTime(2026, 2, 5, 12, 0, 0);
      final recent = DateTime(2026, 2, 5, 11, 59, 55);
      expect(recent.toRelativeTime(relativeTo: now), 'baru saja');
    });

    test('formats minutes ago', () {
      final now = DateTime(2026, 2, 5, 12, 0, 0);
      final fiveMinutesAgo = DateTime(2026, 2, 5, 11, 55, 0);
      expect(fiveMinutesAgo.toRelativeTime(relativeTo: now), '5 menit lalu');
    });

    test('formats hours ago', () {
      final now = DateTime(2026, 2, 5, 12, 0, 0);
      final threeHoursAgo = DateTime(2026, 2, 5, 9, 0, 0);
      expect(threeHoursAgo.toRelativeTime(relativeTo: now), '3 jam lalu');
    });

    test('formats "kemarin" for yesterday', () {
      final now = DateTime(2026, 2, 5, 12, 0, 0);
      final yesterday = DateTime(2026, 2, 4, 12, 0, 0);
      expect(yesterday.toRelativeTime(relativeTo: now), 'kemarin');
    });

    test('formats days ago', () {
      final now = DateTime(2026, 2, 5, 12, 0, 0);
      final twoDaysAgo = DateTime(2026, 2, 3, 12, 0, 0);
      expect(twoDaysAgo.toRelativeTime(relativeTo: now), '2 hari lalu');
    });

    test('formats weeks ago', () {
      final now = DateTime(2026, 2, 15, 12, 0, 0);
      final oneWeekAgo = DateTime(2026, 2, 8, 12, 0, 0);
      final twoWeeksAgo = DateTime(2026, 2, 1, 12, 0, 0);
      expect(oneWeekAgo.toRelativeTime(relativeTo: now), 'minggu lalu');
      expect(twoWeeksAgo.toRelativeTime(relativeTo: now), '2 minggu lalu');
    });

    test('formats months ago', () {
      final now = DateTime(2026, 3, 15, 12, 0, 0);
      final oneMonthAgo = DateTime(2026, 2, 15, 12, 0, 0);
      final twoMonthsAgo = DateTime(2026, 1, 15, 12, 0, 0);
      expect(oneMonthAgo.toRelativeTime(relativeTo: now), 'bulan lalu');
      expect(twoMonthsAgo.toRelativeTime(relativeTo: now), '2 bulan lalu');
    });

    test('formats years ago', () {
      final now = DateTime(2026, 2, 5, 12, 0, 0);
      final oneYearAgo = DateTime(2025, 2, 5, 12, 0, 0);
      final twoYearsAgo = DateTime(2024, 2, 5, 12, 0, 0);
      expect(oneYearAgo.toRelativeTime(relativeTo: now), 'tahun lalu');
      expect(twoYearsAgo.toRelativeTime(relativeTo: now), '2 tahun lalu');
    });

    test('formats future dates', () {
      final now = DateTime(2026, 2, 5, 12, 0, 0);
      final tomorrow = DateTime(2026, 2, 6, 12, 0, 0);
      final inTwoDays = DateTime(2026, 2, 7, 12, 0, 0);
      expect(tomorrow.toRelativeTime(relativeTo: now), 'besok');
      expect(inTwoDays.toRelativeTime(relativeTo: now), 'dalam 2 hari');
    });
  });

  group('Indonesian Timezone', () {
    test('returns correct timezone labels', () {
      expect(IndoTimezone.wib.label, 'WIB');
      expect(IndoTimezone.wita.label, 'WITA');
      expect(IndoTimezone.wit.label, 'WIT');
    });

    test('returns correct UTC offsets', () {
      expect(IndoTimezone.wib.utcOffset, 7);
      expect(IndoTimezone.wita.utcOffset, 8);
      expect(IndoTimezone.wit.utcOffset, 9);
    });

    test('returns correct full names', () {
      expect(IndoTimezone.wib.fullName, 'Waktu Indonesia Barat');
      expect(IndoTimezone.wita.fullName, 'Waktu Indonesia Tengah');
      expect(IndoTimezone.wit.fullName, 'Waktu Indonesia Timur');
    });

    test('can get timezone label from DateTime', () {
      final date = DateTime.now();
      expect(date.toTimezoneLabel(IndoTimezone.wib), 'WIB');
    });
  });

  group('Date Helpers', () {
    test('checks if date is weekend', () {
      final saturday = DateTime(2026, 2, 7); // Saturday
      final sunday = DateTime(2026, 2, 8); // Sunday
      final monday = DateTime(2026, 2, 9); // Monday

      expect(saturday.isWeekend, true);
      expect(sunday.isWeekend, true);
      expect(monday.isWeekend, false);
      expect(monday.isWeekday, true);
    });

    test('gets start and end of day', () {
      final date = DateTime(2026, 2, 5, 14, 30, 45);
      final startOfDay = date.startOfDay;
      final endOfDay = date.endOfDay;

      expect(startOfDay.hour, 0);
      expect(startOfDay.minute, 0);
      expect(startOfDay.second, 0);
      expect(startOfDay.millisecond, 0);

      expect(endOfDay.hour, 23);
      expect(endOfDay.minute, 59);
      expect(endOfDay.second, 59);
      expect(endOfDay.millisecond, 999);
    });

    test('checks if date is today, yesterday, or tomorrow', () {
      final now = DateTime.now();
      expect(now.isToday, true);

      final yesterday = now.subtract(const Duration(days: 1));
      expect(yesterday.isYesterday, true);

      final tomorrow = now.add(const Duration(days: 1));
      expect(tomorrow.isTomorrow, true);
    });

    test('gets start and end of week', () {
      final thursday = DateTime(2026, 2, 5); // Thursday
      final startOfWeek = thursday.startOfWeek;
      final endOfWeek = thursday.endOfWeek;

      expect(startOfWeek.weekday, DateTime.monday);
      expect(endOfWeek.weekday, DateTime.sunday);
    });

    test('gets start and end of month', () {
      final date = DateTime(2026, 2, 15);
      final startOfMonth = date.startOfMonth;
      final endOfMonth = date.endOfMonth;

      expect(startOfMonth.day, 1);
      expect(endOfMonth.day, 28); // February 2026 has 28 days
    });

    test('gets start and end of year', () {
      final date = DateTime(2026, 6, 15);
      final startOfYear = date.startOfYear;
      final endOfYear = date.endOfYear;

      expect(startOfYear.month, 1);
      expect(startOfYear.day, 1);
      expect(endOfYear.month, 12);
      expect(endOfYear.day, 31);
    });

    test('checks if dates are in same period', () {
      final date1 = DateTime(2026, 2, 5, 10, 0, 0);
      final date2 = DateTime(2026, 2, 5, 15, 0, 0);
      final date3 = DateTime(2026, 2, 6, 10, 0, 0);

      expect(date1.isSameDay(date2), true);
      expect(date1.isSameDay(date3), false);
      expect(date1.isSameMonth(date3), true);
      expect(date1.isSameYear(date3), true);
    });

    test('creates today, yesterday, and tomorrow dates', () {
      final today = IndoDateTimeExtension.today();
      final yesterday = IndoDateTimeExtension.yesterday();
      final tomorrow = IndoDateTimeExtension.tomorrow();

      expect(today.isToday, true);
      expect(yesterday.isYesterday, true);
      expect(tomorrow.isTomorrow, true);
    });
  });

  group('Static Formatter Methods', () {
    test('formats using static methods', () {
      final date = DateTime(2026, 2, 5);

      expect(IndoDateFormatter.formatLong(date), 'Kamis, 5 Februari 2026');
      expect(IndoDateFormatter.formatShort(date), '5 Feb 2026');
      expect(
        IndoDateFormatter.formatCustom(date, 'D MMMM YYYY'),
        '5 Februari 2026',
      );
    });
  });
}
