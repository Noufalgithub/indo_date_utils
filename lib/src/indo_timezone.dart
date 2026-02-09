/// Indonesian timezone identifiers.
enum IndoTimezone {
  /// Waktu Indonesia Barat (UTC+7) - Western Indonesian Time
  /// Covers: Sumatra, Java, West/Central Kalimantan
  wib,

  /// Waktu Indonesia Tengah (UTC+8) - Central Indonesian Time
  /// Covers: Bali, Nusa Tenggara, South/East Kalimantan, Sulawesi
  wita,

  /// Waktu Indonesia Timur (UTC+9) - Eastern Indonesian Time
  /// Covers: Maluku, Papua
  wit,
}

/// Extension methods for [IndoTimezone].
extension IndoTimezoneExtension on IndoTimezone {
  /// Returns the timezone label (e.g., "WIB", "WITA", "WIT").
  String get label {
    switch (this) {
      case IndoTimezone.wib:
        return 'WIB';
      case IndoTimezone.wita:
        return 'WITA';
      case IndoTimezone.wit:
        return 'WIT';
    }
  }

  /// Returns the UTC offset in hours.
  int get utcOffset {
    switch (this) {
      case IndoTimezone.wib:
        return 7;
      case IndoTimezone.wita:
        return 8;
      case IndoTimezone.wit:
        return 9;
    }
  }

  /// Returns the full timezone name in Indonesian.
  String get fullName {
    switch (this) {
      case IndoTimezone.wib:
        return 'Waktu Indonesia Barat';
      case IndoTimezone.wita:
        return 'Waktu Indonesia Tengah';
      case IndoTimezone.wit:
        return 'Waktu Indonesia Timur';
    }
  }
}
