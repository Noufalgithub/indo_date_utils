# indo_date_utils

Lightweight, production-ready date and time utilities specifically designed for Indonesian applications. Provides locale-aware formatting, relative time, timezone helpers, and convenient date manipulation methods.

## Features

✨ **Indonesian Date Formatting**
- Long format: "Senin, 5 Februari 2026"
- Short format: "5 Feb 2026"
- Custom format patterns

⏰ **Relative Time Formatter**
- "baru saja" (just now)
- "5 menit lalu" (5 minutes ago)
- "kemarin" (yesterday)
- "2 hari lalu" (2 days ago)

🌏 **Indonesian Timezone Support**
- WIB (Waktu Indonesia Barat - UTC+7)
- WITA (Waktu Indonesia Tengah - UTC+8)
- WIT (Waktu Indonesia Timur - UTC+9)

🛠️ **Date Helpers**
- Weekend/weekday checks
- Start/end of day, week, month, year
- Today, yesterday, tomorrow helpers
- Date comparison utilities

## Installation

Add this to your package's `pubspec.yaml` file:

```yaml
dependencies:
  indo_date_utils: ^1.0.0
```

Then run:

```bash
flutter pub get
```

## Usage

### Basic Date Formatting

```dart
import 'package:indo_date_utils/indo_date_utils.dart';

void main() {
  final date = DateTime(2026, 2, 5);
  
  // Long format
  print(date.toIndoDate()); // "Kamis, 5 Februari 2026"
  
  // Short format
  print(date.toIndoDateShort()); // "5 Feb 2026"
  
  // Custom format
  print(date.toIndoDateCustom('D MMMM YYYY')); // "5 Februari 2026"
  print(date.toIndoDateCustom('DD/MM/YYYY')); // "05/02/2026"
}
```

### Relative Time

```dart
final now = DateTime.now();
final fiveMinutesAgo = now.subtract(Duration(minutes: 5));
final yesterday = now.subtract(Duration(days: 1));

print(fiveMinutesAgo.toRelativeTime()); // "5 menit lalu"
print(yesterday.toRelativeTime()); // "kemarin"
```

### Indonesian Timezones

```dart
// Get timezone information
print(IndoTimezone.wib.label); // "WIB"
print(IndoTimezone.wib.fullName); // "Waktu Indonesia Barat"
print(IndoTimezone.wib.utcOffset); // 7

// Use with DateTime
final date = DateTime.now();
print('${date.toIndoDate()} ${date.toTimezoneLabel(IndoTimezone.wib)}');
// "Senin, 9 Februari 2026 WIB"
```

### Date Helpers

```dart
final date = DateTime.now();

// Check day type
print(date.isWeekend); // true/false
print(date.isWeekday); // true/false

// Check relative dates
print(date.isToday); // true
print(date.isYesterday); // false
print(date.isTomorrow); // false

// Get boundaries
print(date.startOfDay); // Today at 00:00:00
print(date.endOfDay); // Today at 23:59:59.999
print(date.startOfWeek); // Monday of this week
print(date.endOfMonth); // Last day of this month

// Static helpers
final today = IndoDateTimeExtension.today();
final yesterday = IndoDateTimeExtension.yesterday();
final tomorrow = IndoDateTimeExtension.tomorrow();

// Compare dates
final date1 = DateTime(2026, 2, 5, 10, 0);
final date2 = DateTime(2026, 2, 5, 15, 0);
print(date1.isSameDay(date2)); // true
print(date1.isSameMonth(date2)); // true
```

### Custom Format Patterns

Supported patterns for `toIndoDateCustom()`:

| Pattern | Description | Example |
|---------|-------------|---------|
| `DDDD` | Full day name | Senin |
| `DDD` | Short day name | Sen |
| `DD` | Day with leading zero | 05 |
| `D` | Day without leading zero | 5 |
| `MMMM` | Full month name | Februari |
| `MMM` | Short month name | Feb |
| `MM` | Month with leading zero | 02 |
| `M` | Month without leading zero | 2 |
| `YYYY` | Full year | 2026 |
| `YY` | Short year | 26 |

Example patterns:
```dart
date.toIndoDateCustom('DDDD, D MMMM YYYY'); // "Kamis, 5 Februari 2026"
date.toIndoDateCustom('D/M/YYYY'); // "5/2/2026"
date.toIndoDateCustom('DD-MM-YY'); // "05-02-26"
date.toIndoDateCustom('DDD, D MMM YY'); // "Kam, 5 Feb 26"
```

## API Reference

### Extension Methods on DateTime

- `toIndoDate()` - Format to long Indonesian date
- `toIndoDateShort()` - Format to short Indonesian date
- `toIndoDateCustom(String pattern)` - Format with custom pattern
- `toRelativeTime({DateTime? relativeTo})` - Format to relative time
- `toTimezoneLabel(IndoTimezone timezone)` - Get timezone label
- `isWeekend` - Check if weekend
- `isWeekday` - Check if weekday
- `isToday` - Check if today
- `isYesterday` - Check if yesterday
- `isTomorrow` - Check if tomorrow
- `startOfDay` - Get start of day
- `endOfDay` - Get end of day
- `startOfWeek` - Get start of week (Monday)
- `endOfWeek` - Get end of week (Sunday)
- `startOfMonth` - Get start of month
- `endOfMonth` - Get end of month
- `startOfYear` - Get start of year
- `endOfYear` - Get end of year
- `isSameDay(DateTime other)` - Check if same day
- `isSameWeek(DateTime other)` - Check if same week
- `isSameMonth(DateTime other)` - Check if same month
- `isSameYear(DateTime other)` - Check if same year

### Static Methods

- `IndoDateTimeExtension.today()` - Get today at 00:00:00
- `IndoDateTimeExtension.yesterday()` - Get yesterday at 00:00:00
- `IndoDateTimeExtension.tomorrow()` - Get tomorrow at 00:00:00
- `IndoDateFormatter.formatLong(DateTime date)` - Format to long date
- `IndoDateFormatter.formatShort(DateTime date)` - Format to short date
- `IndoDateFormatter.formatCustom(DateTime date, String pattern)` - Format with pattern
- `IndoDateFormatter.formatRelative(DateTime date, {DateTime? relativeTo})` - Format to relative time

### Indonesian Timezones

```dart
enum IndoTimezone {
  wib,  // Waktu Indonesia Barat (UTC+7)
  wita, // Waktu Indonesia Tengah (UTC+8)
  wit,  // Waktu Indonesia Timur (UTC+9)
}
```

Properties:
- `label` - Short label (e.g., "WIB")
- `fullName` - Full name in Indonesian
- `utcOffset` - UTC offset in hours

## Requirements

- Dart SDK: >=3.10.7
- Flutter: >=1.17.0
- Pure Dart (no platform-specific dependencies)
- Null-safe

## Testing

Run the test suite:

```bash
flutter test
```

The package includes comprehensive unit tests covering all features.

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Author

Created with ❤️ for the Indonesian Flutter community.
