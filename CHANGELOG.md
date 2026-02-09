# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.0] - 2026-02-09

### Added
- Initial release of indo_date_utils
- Indonesian date formatting (long and short formats)
- Custom date format patterns with support for day/month/year variations
- Relative time formatting in Indonesian ("baru saja", "5 menit lalu", etc.)
- Indonesian timezone support (WIB, WITA, WIT)
- Comprehensive date helper methods:
  - Weekend/weekday checks
  - Start/end of day, week, month, year
  - Today, yesterday, tomorrow helpers
  - Date comparison utilities (isSameDay, isSameWeek, etc.)
- Extension methods on DateTime for clean API
- Static helper class (IndoDateFormatter) for alternative usage
- Full null-safety support
- Comprehensive unit test coverage
- Complete documentation and examples

### Features
- Pure Dart implementation (no platform dependencies)
- Flutter compatible
- Locale-aware for Indonesian language
- Production-ready and lightweight
- Easy to integrate and use
