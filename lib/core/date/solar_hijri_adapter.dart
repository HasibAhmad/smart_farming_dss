import 'package:shamsi_date/shamsi_date.dart' as sh;
import 'package:smart_farming_dss/domain/dss/solar_hijri_date.dart';

/// Bridges Flutter's `DateTime` (Gregorian) to the pure-Dart
/// [SolarHijriDate] used by the DSS engines, and back.
///
/// The domain layer cannot depend on `shamsi_date` (it is a third-party
/// package), so this adapter sits in the `core/` layer where Flutter and
/// third-party packages are allowed.
class SolarHijriAdapter {
  const SolarHijriAdapter();

  /// Convert a Gregorian [DateTime] (interpreted as local-time year/month/day)
  /// to the Solar Hijri value type used by the DSS engines.
  static SolarHijriDate fromGregorian(DateTime date) {
    final j = sh.Jalali.fromDateTime(date);
    return SolarHijriDate(year: j.year, month: j.month, day: j.day);
  }

  /// Inverse of [fromGregorian]. Returns midnight local time on the
  /// corresponding Gregorian date.
  static DateTime toGregorian(SolarHijriDate date) {
    final g = sh.Jalali(date.year, date.month, date.day).toGregorian();
    return DateTime(g.year, g.month, g.day);
  }

  /// "Today" in Solar Hijri using the device clock.
  static SolarHijriDate today() => fromGregorian(DateTime.now());
}

/// Solar Hijri month names in Dari (the source-of-truth locale).
///
/// Index `0` is unused so callers can use the natural 1-based month index.
const solarHijriMonthsDari = <String>[
  '',
  'حمل',
  'ثور',
  'جوزا',
  'سرطان',
  'اسد',
  'سنبله',
  'میزان',
  'عقرب',
  'قوس',
  'جدی',
  'دلو',
  'حوت',
];

/// Solar Hijri month names in Pashto (Afghan civil names).
const solarHijriMonthsPashto = <String>[
  '',
  'وری',
  'غویی',
  'غبرگولی',
  'چنګاښ',
  'زمری',
  'وږی',
  'تله',
  'لړم',
  'لیندۍ',
  'مرغومی',
  'سلواغه',
  'کب',
];

/// English transliteration of Solar Hijri months — used in the English UI
/// when the bilingual date display includes the SH month.
const solarHijriMonthsEnglish = <String>[
  '',
  'Hamal',
  'Sawr',
  'Jawza',
  'Saratan',
  'Asad',
  'Sunbula',
  'Mizan',
  'Aqrab',
  'Qaws',
  'Jadi',
  'Dalw',
  'Hut',
];
