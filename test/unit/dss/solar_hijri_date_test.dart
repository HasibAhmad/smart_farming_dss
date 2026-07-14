import 'package:flutter_test/flutter_test.dart';

import 'package:smart_farming_dss/domain/dss/solar_hijri_date.dart';

void main() {
  group('SolarHijriDate.dayOfYear', () {
    test('day 1 of month 1 is dayOfYear 1', () {
      const d = SolarHijriDate(year: 1404, month: 1, day: 1);
      expect(d.dayOfYear, 1);
    });

    test('last day of month 1 (31 حمل) is dayOfYear 31', () {
      const d = SolarHijriDate(year: 1404, month: 1, day: 31);
      expect(d.dayOfYear, 31);
    });

    test('first day of month 2 (1 ثور) is dayOfYear 32', () {
      const d = SolarHijriDate(year: 1404, month: 2, day: 1);
      expect(d.dayOfYear, 32);
    });

    test('first day of month 7 (1 میزان) is dayOfYear 187', () {
      // Months 1-6 each have 31 days = 186 days, then +1 = 187.
      const d = SolarHijriDate(year: 1404, month: 7, day: 1);
      expect(d.dayOfYear, 187);
    });

    test('first day of month 12 (1 حوت) is dayOfYear 337', () {
      // 6 × 31 + 5 × 30 = 336, then +1 = 337.
      const d = SolarHijriDate(year: 1404, month: 12, day: 1);
      expect(d.dayOfYear, 337);
    });

    test('consecutive days produce consecutive dayOfYear values', () {
      const a = SolarHijriDate(year: 1404, month: 5, day: 14);
      const b = SolarHijriDate(year: 1404, month: 5, day: 15);
      expect(b.dayOfYear - a.dayOfYear, 1);
    });

    test('rotation index changes day-to-day', () {
      // Five-element pool: indices for two consecutive days must differ.
      const a = SolarHijriDate(year: 1404, month: 3, day: 10);
      const b = SolarHijriDate(year: 1404, month: 3, day: 11);
      expect(a.dayOfYear % 5, isNot(equals(b.dayOfYear % 5)));
    });
  });
}
