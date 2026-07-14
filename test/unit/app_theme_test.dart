import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:smart_farming_dss/app/theme/app_theme.dart';
import 'package:smart_farming_dss/app/theme/earthy_colors.dart';

void main() {
  group('AppTheme', () {
    test('light theme primary is field green #2F5D3A', () {
      final t = AppTheme.light();
      expect(t.colorScheme.primary, const Color(0xFF2F5D3A));
    });

    test('light theme attaches EarthyColors extension', () {
      final t = AppTheme.light();
      final ext = t.extension<EarthyColors>();
      expect(ext, isNotNull);
      expect(ext!.clay, const Color(0xFFB65A2E));
      expect(ext.wheat, const Color(0xFFD99A3A));
      expect(ext.paper, const Color(0xFFF6EFE2));
    });

    test('dark theme uses dark earthy palette', () {
      final t = AppTheme.dark();
      final ext = t.extension<EarthyColors>();
      expect(ext, isNotNull);
      expect(ext!.paper, const Color(0xFF1C1812));
    });

    test('English locale uses Inter for body and Fraunces for headlines', () {
      final t = AppTheme.withLocaleFonts(AppTheme.light(), const Locale('en'));
      expect(t.textTheme.bodyMedium?.fontFamily, 'Inter');
      expect(t.textTheme.headlineMedium?.fontFamily, 'Fraunces');
      expect(t.textTheme.displayLarge?.fontFamily, 'Fraunces');
    });

    test('Dari locale uses Vazirmatn for both body and headlines', () {
      final t = AppTheme.withLocaleFonts(
        AppTheme.light(),
        const Locale('fa', 'AF'),
      );
      expect(t.textTheme.bodyMedium?.fontFamily, 'Vazirmatn');
      expect(t.textTheme.headlineMedium?.fontFamily, 'Vazirmatn');
    });

    test('Pashto locale uses Vazirmatn for both body and headlines', () {
      final t = AppTheme.withLocaleFonts(
        AppTheme.light(),
        const Locale('ps', 'AF'),
      );
      expect(t.textTheme.bodyMedium?.fontFamily, 'Vazirmatn');
      expect(t.textTheme.headlineMedium?.fontFamily, 'Vazirmatn');
    });

    test('CardTheme uses 22px radius and paper-line border', () {
      final t = AppTheme.light();
      final shape = t.cardTheme.shape! as RoundedRectangleBorder;
      expect(shape.borderRadius, BorderRadius.circular(22));
      expect(shape.side.color, const Color(0xFFE2D3B3));
    });

    test('FilledButton has pill shape (radius 999)', () {
      final t = AppTheme.light();
      final style = t.filledButtonTheme.style!;
      final shape = style.shape!.resolve({})! as RoundedRectangleBorder;
      expect(shape.borderRadius, BorderRadius.circular(999));
    });
  });

  group('EarthyColors', () {
    test('lerp at t=0 returns this, at t=1 returns other', () {
      const a = EarthyColors.light;
      const b = EarthyColors.dark;
      expect(a.lerp(b, 0).paper, a.paper);
      expect(a.lerp(b, 1).paper, b.paper);
    });

    test('copyWith preserves unspecified fields', () {
      const original = EarthyColors.light;
      final modified = original.copyWith(clay: const Color(0xFF000000));
      expect(modified.clay, const Color(0xFF000000));
      expect(modified.wheat, original.wheat);
      expect(modified.paper, original.paper);
    });
  });
}
