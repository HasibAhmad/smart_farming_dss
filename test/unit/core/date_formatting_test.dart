import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:smart_farming_dss/core/date/date_formatting.dart';
import 'package:smart_farming_dss/domain/dss/solar_hijri_date.dart';

void main() {
  setUpAll(initializeDateFormatting);

  const date = SolarHijriDate(year: 1404, month: 2, day: 24); // ≈ 2025-05-14

  group('SolarHijriFormatter.formatShort', () {
    test('Dari uses Eastern Arabic-Indic digits and Dari month', () {
      final out = SolarHijriFormatter.formatShort(date, 'fa');
      expect(out, '۲۴ ثور ۱۴۰۴');
    });

    test('English keeps Western digits and English month name', () {
      final out = SolarHijriFormatter.formatShort(date, 'en');
      expect(out, '24 Sawr 1404');
    });

    test('Pashto uses Eastern digits and Pashto month name', () {
      final out = SolarHijriFormatter.formatShort(date, 'ps');
      expect(out, '۲۴ غویی ۱۴۰۴');
    });
  });

  group('SolarHijriFormatter.formatBilingual', () {
    test('English shows SH then Gregorian in parens', () {
      final out = SolarHijriFormatter.formatBilingual(date, 'en');
      expect(out, contains('24 Sawr 1404'));
      expect(out, contains('('));
      expect(out, contains('2025'));
    });
  });
}
