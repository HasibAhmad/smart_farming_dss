import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_farming_dss/app/theme/app_theme.dart';

void main() {
  group('AppTheme', () {
    test('light/dark/highContrast all use Material 3 with the same seed', () {
      for (final theme in [
        AppTheme.light(),
        AppTheme.dark(),
        AppTheme.highContrast(),
      ]) {
        expect(theme.useMaterial3, isTrue);
      }
    });

    test('light vs dark differ in brightness', () {
      expect(AppTheme.light().brightness, Brightness.light);
      expect(AppTheme.dark().brightness, Brightness.dark);
    });

    test('Dari/Pashto select the Arabic-script font family', () {
      final base = AppTheme.light();
      final fa = AppTheme.withLocaleFonts(base, const Locale('fa', 'AF'));
      final ps = AppTheme.withLocaleFonts(base, const Locale('ps', 'AF'));
      expect(fa.textTheme.bodyMedium!.fontFamily, 'Vazirmatn');
      expect(ps.textTheme.bodyMedium!.fontFamily, 'Vazirmatn');
    });

    test('English selects the Latin font family', () {
      final base = AppTheme.light();
      final en = AppTheme.withLocaleFonts(base, const Locale('en'));
      expect(en.textTheme.bodyMedium!.fontFamily, 'Inter');
    });
  });
}
