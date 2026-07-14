import 'package:intl/intl.dart';
import 'package:smart_farming_dss/core/date/solar_hijri_adapter.dart';
import 'package:smart_farming_dss/domain/dss/solar_hijri_date.dart';

/// Locale-aware formatters for Solar Hijri dates.
///
/// Per CLAUDE.md §6.4 the bilingual format is:
///   Solar Hijri primary, Gregorian in parentheses.
///   e.g. `۲۵ ثور ۱۴۰۴ (May 14, 2025)`
class SolarHijriFormatter {
  const SolarHijriFormatter();

  /// Format SH date alone, in the given locale's digit/month-name conventions.
  ///
  /// `localeCode` is the BCP-47 short code: `'fa'`, `'ps'`, or `'en'`.
  static String formatShort(SolarHijriDate date, String localeCode) {
    final monthName = _monthName(date.month, localeCode);
    final localizedDay = _localizeDigits(date.day.toString(), localeCode);
    final localizedYear = _localizeDigits(date.year.toString(), localeCode);
    return '$localizedDay $monthName $localizedYear';
  }

  /// Format SH date with the Gregorian equivalent in parentheses.
  static String formatBilingual(SolarHijriDate date, String localeCode) {
    final sh = formatShort(date, localeCode);
    final greg = toGregorianLabel(date, localeCode);
    return '$sh ($greg)';
  }

  /// Just the Gregorian half of the bilingual label, formatted via `intl`.
  static String toGregorianLabel(SolarHijriDate date, String localeCode) {
    final greg = SolarHijriAdapter.toGregorian(date);
    return DateFormat.yMMMd(localeCode).format(greg);
  }

  static String _monthName(int month, String localeCode) {
    switch (localeCode) {
      case 'ps':
        return solarHijriMonthsPashto[month];
      case 'en':
        return solarHijriMonthsEnglish[month];
      case 'fa':
      default:
        return solarHijriMonthsDari[month];
    }
  }

  /// Convert ASCII digits to Eastern Arabic-Indic digits for fa/ps.
  /// English keeps Western digits.
  static String _localizeDigits(String input, String localeCode) {
    if (localeCode == 'en') return input;
    const eastern = ['۰', '۱', '۲', '۳', '۴', '۵', '۶', '۷', '۸', '۹'];
    final buffer = StringBuffer();
    for (final ch in input.split('')) {
      final code = ch.codeUnitAt(0);
      if (code >= 0x30 && code <= 0x39) {
        buffer.write(eastern[code - 0x30]);
      } else {
        buffer.write(ch);
      }
    }
    return buffer.toString();
  }
}
