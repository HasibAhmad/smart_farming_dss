import 'package:flutter_test/flutter_test.dart';

import 'package:smart_farming_dss/core/date/season.dart';

void main() {
  group('SeasonHelper.fromSolarHijriMonth', () {
    test('months 1..3 (Hamal/Sawr/Jawza) → spring', () {
      for (final m in [1, 2, 3]) {
        expect(SeasonHelper.fromSolarHijriMonth(m), Season.spring);
      }
    });

    test('months 4..6 (Saratan/Asad/Sumbula) → summer', () {
      for (final m in [4, 5, 6]) {
        expect(SeasonHelper.fromSolarHijriMonth(m), Season.summer);
      }
    });

    test('months 7..9 (Mizan/Aqrab/Qaws) → autumn', () {
      for (final m in [7, 8, 9]) {
        expect(SeasonHelper.fromSolarHijriMonth(m), Season.autumn);
      }
    });

    test('months 10..12 (Jadi/Dalw/Hut) → winter', () {
      for (final m in [10, 11, 12]) {
        expect(SeasonHelper.fromSolarHijriMonth(m), Season.winter);
      }
    });

    test('out-of-range months throw RangeError', () {
      expect(() => SeasonHelper.fromSolarHijriMonth(0), throwsRangeError);
      expect(() => SeasonHelper.fromSolarHijriMonth(13), throwsRangeError);
    });
  });
}
