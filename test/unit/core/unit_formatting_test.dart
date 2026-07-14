import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:smart_farming_dss/core/units/unit_formatting.dart';

void main() {
  setUpAll(initializeDateFormatting);

  group('UnitFormatter.number', () {
    test('English uses Western digits and a dot decimal separator', () {
      expect(UnitFormatter.number(5.5, 'en'), '5.5');
    });

    test('Dari uses Eastern Arabic-Indic digits', () {
      final out = UnitFormatter.number(5, 'fa');
      expect(out, contains('۵'));
    });

    test('drops trailing zeros within fractionDigits', () {
      expect(UnitFormatter.number(5, 'en'), '5');
    });

    test('null returns empty string', () {
      expect(UnitFormatter.number(null, 'en'), '');
    });
  });

  group('UnitFormatter.withUnit', () {
    test('English: 5 jerib renders with a non-breaking space', () {
      final out = UnitFormatter.withUnit(5, 'jerib', 'en');
      expect(out, '5 jerib');
    });
  });
}
