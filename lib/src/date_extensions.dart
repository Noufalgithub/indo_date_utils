import 'indo_date_formatter.dart';
import 'indo_timezone.dart';

/// Extension methods on [DateTime] for Indonesian date utilities.
extension IndoDateTimeExtension on DateTime {
  /// Formats this date to Indonesian long format.
  ///
  /// Example: "Senin, 5 Februari 2026"
  String toIndoDate() => IndoDateFormatter.formatLong(this);

  /// Formats this date to Indonesian short format.
  ///
  /// Example: "5 Feb 2026"
  String toIndoDateShort() => IndoDateFormatter.formatShort(this);

  /// Formats this date with a custom pattern.
  ///
  /// See [IndoDateFormatter.formatCustom] for supported patterns.
  String toIndoDateCustom(String pattern) =>
      IndoDateFormatter.formatCustom(this, pattern);

  /// Formats this date to relative time in Indonesian.
  ///
  /// Examples: "baru saja", "5 menit lalu", "kemarin"
  String toRelativeTime({DateTime? relativeTo}) =>
      IndoDateFormatter.formatRelative(this, relativeTo: relativeTo);

  /// Returns the Indonesian timezone label for this date.
  ///
  /// Example: "WIB", "WITA", "WIT"
  String toTimezoneLabel(IndoTimezone timezone) => timezone.label;

  /// Returns true if this date is a weekend (Saturday or Sunday).
  bool get isWeekend =>
      weekday == DateTime.saturday || weekday == DateTime.sunday;

  /// Returns true if this date is a weekday (Monday to Friday).
  bool get isWeekday => !isWeekend;

  /// Returns the start of the day (00:00:00.000).
  DateTime get startOfDay => DateTime(year, month, day);

  /// Returns the end of the day (23:59:59.999).
  DateTime get endOfDay => DateTime(year, month, day, 23, 59, 59, 999, 999);

  /// Returns true if this date is today.
  bool get isToday {
    final now = DateTime.now();
    return year == now.year && month == now.month && day == now.day;
  }

  /// Returns true if this date is yesterday.
  bool get isYesterday {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    return year == yesterday.year &&
        month == yesterday.month &&
        day == yesterday.day;
  }

  /// Returns true if this date is tomorrow.
  bool get isTomorrow {
    final tomorrow = DateTime.now().add(const Duration(days: 1));
    return year == tomorrow.year &&
        month == tomorrow.month &&
        day == tomorrow.day;
  }

  /// Returns a new [DateTime] representing today at 00:00:00.
  static DateTime today() => DateTime.now().startOfDay;

  /// Returns a new [DateTime] representing yesterday at 00:00:00.
  static DateTime yesterday() =>
      DateTime.now().subtract(const Duration(days: 1)).startOfDay;

  /// Returns a new [DateTime] representing tomorrow at 00:00:00.
  static DateTime tomorrow() =>
      DateTime.now().add(const Duration(days: 1)).startOfDay;

  /// Returns the start of the week (Monday at 00:00:00).
  DateTime get startOfWeek {
    final daysToSubtract = weekday - 1;
    return subtract(Duration(days: daysToSubtract)).startOfDay;
  }

  /// Returns the end of the week (Sunday at 23:59:59.999).
  DateTime get endOfWeek {
    final daysToAdd = 7 - weekday;
    return add(Duration(days: daysToAdd)).endOfDay;
  }

  /// Returns the start of the month (1st day at 00:00:00).
  DateTime get startOfMonth => DateTime(year, month, 1);

  /// Returns the end of the month (last day at 23:59:59.999).
  DateTime get endOfMonth => DateTime(year, month + 1, 0, 23, 59, 59, 999, 999);

  /// Returns the start of the year (January 1st at 00:00:00).
  DateTime get startOfYear => DateTime(year, 1, 1);

  /// Returns the end of the year (December 31st at 23:59:59.999).
  DateTime get endOfYear => DateTime(year, 12, 31, 23, 59, 59, 999, 999);

  /// Returns true if this date is in the same day as [other].
  bool isSameDay(DateTime other) =>
      year == other.year && month == other.month && day == other.day;

  /// Returns true if this date is in the same week as [other].
  bool isSameWeek(DateTime other) {
    final thisWeekStart = startOfWeek;
    final otherWeekStart = other.startOfWeek;
    return thisWeekStart.isSameDay(otherWeekStart);
  }

  /// Returns true if this date is in the same month as [other].
  bool isSameMonth(DateTime other) =>
      year == other.year && month == other.month;

  /// Returns true if this date is in the same year as [other].
  bool isSameYear(DateTime other) => year == other.year;
}
