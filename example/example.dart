// ignore_for_file: avoid_print

import 'package:indo_date_utils/indo_date_utils.dart';

void main() {
  print('=== Indo Date Utils Examples ===\n');

  // Example 1: Basic Date Formatting
  print('1. Basic Date Formatting:');
  final date = DateTime(2026, 2, 5);
  print('   Long format: ${date.toIndoDate()}');
  print('   Short format: ${date.toIndoDateShort()}');
  print('   Custom format: ${date.toIndoDateCustom('DDDD, D MMMM YYYY')}');
  print('   Custom format: ${date.toIndoDateCustom('DD/MM/YYYY')}\n');

  // Example 2: Relative Time
  print('2. Relative Time:');
  final now = DateTime.now();
  final fiveMinutesAgo = now.subtract(const Duration(minutes: 5));
  final threeHoursAgo = now.subtract(const Duration(hours: 3));
  final yesterday = now.subtract(const Duration(days: 1));
  final twoDaysAgo = now.subtract(const Duration(days: 2));

  print('   5 minutes ago: ${fiveMinutesAgo.toRelativeTime()}');
  print('   3 hours ago: ${threeHoursAgo.toRelativeTime()}');
  print('   Yesterday: ${yesterday.toRelativeTime()}');
  print('   2 days ago: ${twoDaysAgo.toRelativeTime()}\n');

  // Example 3: Indonesian Timezones
  print('3. Indonesian Timezones:');
  print(
    '   WIB: ${IndoTimezone.wib.fullName} (UTC+${IndoTimezone.wib.utcOffset})',
  );
  print(
    '   WITA: ${IndoTimezone.wita.fullName} (UTC+${IndoTimezone.wita.utcOffset})',
  );
  print(
    '   WIT: ${IndoTimezone.wit.fullName} (UTC+${IndoTimezone.wit.utcOffset})',
  );
  print(
    '   Current time: ${now.toIndoDate()} ${now.toTimezoneLabel(IndoTimezone.wib)}\n',
  );

  // Example 4: Date Helpers
  print('4. Date Helpers:');
  print('   Is today weekend? ${now.isWeekend}');
  print('   Is today weekday? ${now.isWeekday}');
  print('   Start of day: ${now.startOfDay}');
  print('   End of day: ${now.endOfDay}');
  print('   Start of week: ${now.startOfWeek.toIndoDate()}');
  print('   End of month: ${now.endOfMonth.toIndoDate()}\n');

  // Example 5: Date Comparisons
  print('5. Date Comparisons:');
  final date1 = DateTime(2026, 2, 5, 10, 0);
  final date2 = DateTime(2026, 2, 5, 15, 0);
  final date3 = DateTime(2026, 2, 6, 10, 0);

  print('   ${date1.toIndoDate()} and ${date2.toIndoDate()}');
  print('   Same day? ${date1.isSameDay(date2)}');
  print('   Same month? ${date1.isSameMonth(date3)}');
  print('   Same year? ${date1.isSameYear(date3)}\n');

  // Example 6: Static Helpers
  print('6. Static Helpers:');
  final today = IndoDateTimeExtension.today();
  final yesterdayStatic = IndoDateTimeExtension.yesterday();
  final tomorrow = IndoDateTimeExtension.tomorrow();

  print('   Today: ${today.toIndoDate()}');
  print('   Yesterday: ${yesterdayStatic.toIndoDate()}');
  print('   Tomorrow: ${tomorrow.toIndoDate()}\n');

  // Example 7: All Day Names
  print('7. All Indonesian Day Names:');
  for (var i = 0; i < 7; i++) {
    final testDate = DateTime(2026, 2, 2 + i); // Starting from Monday
    print('   ${testDate.toIndoDate()}');
  }
  print('');

  // Example 8: All Month Names
  print('8. All Indonesian Month Names:');
  for (var month = 1; month <= 12; month++) {
    final testDate = DateTime(2026, month, 15);
    print('   ${testDate.toIndoDateShort()}');
  }
  print('');

  // Example 9: Custom Format Patterns
  print('9. Custom Format Patterns:');
  final sampleDate = DateTime(2026, 2, 5);
  print(
    '   DDDD, D MMMM YYYY: ${sampleDate.toIndoDateCustom('DDDD, D MMMM YYYY')}',
  );
  print('   D/M/YYYY: ${sampleDate.toIndoDateCustom('D/M/YYYY')}');
  print('   DD-MM-YY: ${sampleDate.toIndoDateCustom('DD-MM-YY')}');
  print('   DDD, D MMM YY: ${sampleDate.toIndoDateCustom('DDD, D MMM YY')}');
  print('');

  // Example 10: Real-world Use Case - Blog Post
  print('10. Real-world Use Case - Blog Post:');
  final publishDate = DateTime(2026, 1, 15, 14, 30);
  print('   Published: ${publishDate.toIndoDate()}');
  print('   Time ago: ${publishDate.toRelativeTime()}');
  print('   Timezone: ${publishDate.toTimezoneLabel(IndoTimezone.wib)}');
  print('   Is weekend post? ${publishDate.isWeekend}');
}
