import 'package:flutter_test/flutter_test.dart';
import 'package:smart_farming_dss/core/units/area_units.dart';

void main() {
  group('AreaUnits (MAIL convention 1 jerib = 0.2 ha)', () {
    test('1 jerib = 0.2 ha', () {
      expect(AreaUnits.jeribToHectare(1), closeTo(0.2, 1e-9));
    });

    test('5 jerib = 1 ha', () {
      expect(AreaUnits.jeribToHectare(5), closeTo(1, 1e-9));
    });

    test('1 ha = 5 jerib', () {
      expect(AreaUnits.hectareToJerib(1), closeTo(5, 1e-9));
    });

    test('round-trip is stable across 200 random values', () {
      for (var i = 0; i < 200; i++) {
        final j = i * 0.37 + 0.5;
        final back = AreaUnits.hectareToJerib(AreaUnits.jeribToHectare(j));
        expect(back, closeTo(j, 1e-9));
      }
    });
  });
}
