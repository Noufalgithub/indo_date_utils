import 'constants.dart';

/// Static helper class for Indonesian date formatting.
class IndoDateFormatter {
  IndoDateFormatter._();

  /// Formats a [DateTime] to Indonesian long format.
  ///
  /// Example: "Senin, 5 Februari 2026"
  static String formatLong(DateTime date) {
    final dayName = indoDayNames[date.weekday - 1];
    final monthName = indoMonthNames[date.month - 1];
    return '$dayName, ${date.day} $monthName ${date.year}';
  }

  /// Formats a [DateTime] to Indonesian short format.
  ///
  /// Example: "5 Feb 2026"
  static String formatShort(DateTime date) {
    final monthName = indoMonthNamesShort[date.month - 1];
    return '${date.day} $monthName ${date.year}';
  }

  /// Formats a [DateTime] with custom pattern.
  ///
  /// Supported patterns:
  /// - `DDDD`: Full day name (e.g., "Senin")
  /// - `DDD`: Short day name (e.g., "Sen")
  /// - `DD`: Day with leading zero (e.g., "05")
  /// - `D`: Day without leading zero (e.g., "5")
  /// - `MMMM`: Full month name (e.g., "Februari")
  /// - `MMM`: Short month name (e.g., "Feb")
  /// - `MM`: Month with leading zero (e.g., "02")
  /// - `M`: Month without leading zero (e.g., "2")
  /// - `YYYY`: Full year (e.g., "2026")
  /// - `YY`: Short year (e.g., "26")
  ///
  /// Example: `formatCustom(date, "DDDD, D MMMM YYYY")` → "Senin, 5 Februari 2026"
  static String formatCustom(DateTime date, String pattern) {
    var result = pattern;

    // Day names
    result = result.replaceAll('DDDD', indoDayNames[date.weekday - 1]);
    result = result.replaceAll('DDD', indoDayNamesShort[date.weekday - 1]);

    // Day numbers
    result = result.replaceAll('DD', date.day.toString().padLeft(2, '0'));
    result = result.replaceAll('D', date.day.toString());

    // Month names
    result = result.replaceAll('MMMM', indoMonthNames[date.month - 1]);
    result = result.replaceAll('MMM', indoMonthNamesShort[date.month - 1]);

    // Month numbers
    result = result.replaceAll('MM', date.month.toString().padLeft(2, '0'));
    result = result.replaceAll('M', date.month.toString());

    // Year
    result = result.replaceAll('YYYY', date.year.toString());
    result = result.replaceAll(
      'YY',
      (date.year % 100).toString().padLeft(2, '0'),
    );

    return result;
  }

  /// Formats a [DateTime] to relative time in Indonesian.
  ///
  /// Examples:
  /// - "baru saja" (just now)
  /// - "5 menit lalu" (5 minutes ago)
  /// - "3 jam lalu" (3 hours ago)
  /// - "kemarin" (yesterday)
  /// - "2 hari lalu" (2 days ago)
  /// - "minggu lalu" (last week)
  /// - "2 minggu lalu" (2 weeks ago)
  /// - "bulan lalu" (last month)
  /// - "2 bulan lalu" (2 months ago)
  /// - "tahun lalu" (last year)
  /// - "2 tahun lalu" (2 years ago)
  static String formatRelative(DateTime date, {DateTime? relativeTo}) {
    final now = relativeTo ?? DateTime.now();
    final difference = now.difference(date);

    if (difference.isNegative) {
      // Future dates
      final absDiff = difference.abs();
      if (absDiff.inSeconds < 60) {
        return 'dalam beberapa detik';
      } else if (absDiff.inMinutes < 60) {
        final minutes = absDiff.inMinutes;
        return 'dalam $minutes menit';
      } else if (absDiff.inHours < 24) {
        final hours = absDiff.inHours;
        return 'dalam $hours jam';
      } else if (absDiff.inDays == 1) {
        return 'besok';
      } else if (absDiff.inDays < 7) {
        return 'dalam ${absDiff.inDays} hari';
      } else if (absDiff.inDays < 28) {
        final weeks = (absDiff.inDays / 7).floor();
        return weeks == 1 ? 'minggu depan' : 'dalam $weeks minggu';
      } else if (absDiff.inDays < 365) {
        final months = (absDiff.inDays / 30.44)
            .round(); // Average days per month
        if (months < 1) {
          final weeks = (absDiff.inDays / 7).floor();
          return 'dalam $weeks minggu';
        }
        return months == 1 ? 'bulan depan' : 'dalam $months bulan';
      } else {
        final years = (absDiff.inDays / 365).floor();
        return years == 1 ? 'tahun depan' : 'dalam $years tahun';
      }
    }

    // Past dates
    if (difference.inSeconds < 10) {
      return 'baru saja';
    } else if (difference.inSeconds < 60) {
      return '${difference.inSeconds} detik lalu';
    } else if (difference.inMinutes < 60) {
      final minutes = difference.inMinutes;
      return '$minutes menit lalu';
    } else if (difference.inHours < 24) {
      final hours = difference.inHours;
      return '$hours jam lalu';
    } else if (difference.inDays == 1) {
      return 'kemarin';
    } else if (difference.inDays < 7) {
      return '${difference.inDays} hari lalu';
    } else if (difference.inDays < 28) {
      final weeks = (difference.inDays / 7).floor();
      return weeks == 1 ? 'minggu lalu' : '$weeks minggu lalu';
    } else if (difference.inDays < 365) {
      final months = (difference.inDays / 30.44)
          .round(); // Average days per month
      if (months < 1) {
        final weeks = (difference.inDays / 7).floor();
        return '$weeks minggu lalu';
      }
      return months == 1 ? 'bulan lalu' : '$months bulan lalu';
    } else {
      final years = (difference.inDays / 365).floor();
      return years == 1 ? 'tahun lalu' : '$years tahun lalu';
    }
  }
}
