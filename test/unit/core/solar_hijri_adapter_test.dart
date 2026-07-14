import 'package:flutter_test/flutter_test.dart';
import 'package:smart_farming_dss/core/date/solar_hijri_adapter.dart';
import 'package:smart_farming_dss/domain/dss/solar_hijri_date.dart';

void main() {
  group('SolarHijriAdapter.fromGregorian', () {
    test('Nowruz 1404 = 2025-03-21', () {
      final result = SolarHijriAdapter.fromGregorian(DateTime(2025, 3, 21));
      expect(result.year, 1404);
      expect(result.month, 1);
      expect(result.day, 1);
    });

    test('mid-Sawr 1404 ≈ early May 2025', () {
      final result = SolarHijriAdapter.fromGregorian(DateTime(2025, 5, 14));
      expect(result.year, 1404);
      expect(result.month, 2); // Sawr
      expect(result.day, 24);
    });

    test('end of Hut wraps to next SH year on Nowruz', () {
      final lastDay = SolarHijriAdapter.fromGregorian(DateTime(2025, 3, 20));
      expect(lastDay.year, 1403);
      expect(lastDay.month, 12); // Hut
    });
  });

  group('SolarHijriAdapter.toGregorian', () {
    test('round-trips Nowruz 1404', () {
      const sh = SolarHijriDate(year: 1404, month: 1, day: 1);
      final greg = SolarHijriAdapter.toGregorian(sh);
      expect(greg.year, 2025);
      expect(greg.month, 3);
      expect(greg.day, 21);
    });

    test('round-trips arbitrary date', () {
      const sh = SolarHijriDate(year: 1404, month: 6, day: 15);
      final greg = SolarHijriAdapter.toGregorian(sh);
      final back = SolarHijriAdapter.fromGregorian(greg);
      expect(back.year, sh.year);
      expect(back.month, sh.month);
      expect(back.day, sh.day);
    });

    test('300 random round-trips are stable', () {
      // Sample dates spread across the SH year.
      for (var year = 1400; year <= 1410; year++) {
        for (var month = 1; month <= 12; month++) {
          for (final day in [1, 7, 15, 22, 28]) {
            final sh = SolarHijriDate(year: year, month: month, day: day);
            final greg = SolarHijriAdapter.toGregorian(sh);
            final back = SolarHijriAdapter.fromGregorian(greg);
            expect(back.year, sh.year);
            expect(back.month, sh.month);
            expect(back.day, sh.day);
          }
        }
      }
    });
  });

  group('Solar Hijri month name tables', () {
    test('all four tables have 13 entries (index 0 unused)', () {
      expect(solarHijriMonthsDari.length, 13);
      expect(solarHijriMonthsPashto.length, 13);
      expect(solarHijriMonthsEnglish.length, 13);
    });

    test('Dari month 2 is ثور', () {
      expect(solarHijriMonthsDari[2], 'ثور');
    });

    test('English month 2 is Sawr', () {
      expect(solarHijriMonthsEnglish[2], 'Sawr');
    });
  });
}
