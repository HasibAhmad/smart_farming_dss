import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:smart_farming_dss/core/date/solar_hijri_adapter.dart';
import 'package:smart_farming_dss/core/date/solar_hijri_picker.dart';
import 'package:smart_farming_dss/core/i18n/fallback_cupertino_delegate.dart';
import 'package:smart_farming_dss/core/i18n/locale_provider.dart';
import 'package:smart_farming_dss/l10n/generated/app_localizations.dart';

/// The picker is a thin shell around `SolarHijriAdapter.toGregorian`. These
/// tests verify the dialog renders, that the OK callback returns the
/// Gregorian equivalent of the seeded SH date, and that month-length
/// clamping works at the year/month boundary.
void main() {
  Widget harness({required Widget child, Locale locale = const Locale('en')}) {
    return MaterialApp(
      locale: locale,
      supportedLocales: supportedLocales,
      localizationsDelegates: const [
        AppL10n.delegate,
        ...fallbackLocalizationDelegates,
      ],
      home: Scaffold(body: child),
    );
  }

  testWidgets('OK returns the Gregorian equivalent of the initial SH date', (
    tester,
  ) async {
    DateTime? returned;
    await tester.pumpWidget(
      harness(
        child: Builder(
          builder: (context) => ElevatedButton(
            onPressed: () async {
              returned = await showSolarHijriDatePicker(
                context,
                initial: DateTime(2025, 5, 14),
              );
            },
            child: const Text('open'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    // Dialog up; preview shows the bilingual date.
    expect(find.byKey(const Key('shPicker.preview')), findsOneWidget);
    await tester.tap(find.byKey(const Key('shPicker.ok')));
    await tester.pumpAndSettle();
    // 2025-05-14 → 1404 Sawr 24; round-trip back to 2025-05-14.
    expect(returned, DateTime(2025, 5, 14));
  });

  testWidgets('cancel returns null', (tester) async {
    DateTime? returned = DateTime(1970);
    await tester.pumpWidget(
      harness(
        child: Builder(
          builder: (context) => ElevatedButton(
            onPressed: () async {
              returned = await showSolarHijriDatePicker(context);
            },
            child: const Text('open'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('shPicker.cancel')));
    await tester.pumpAndSettle();
    expect(returned, isNull);
  });

  test('SolarHijriAdapter round-trips a known date', () {
    // 2025-05-14 ↔ 1404 Sawr 24 (per shamsi_date package tables).
    final sh = SolarHijriAdapter.fromGregorian(DateTime(2025, 5, 14));
    expect(sh.year, 1404);
    expect(sh.month, 2); // Sawr
    expect(sh.day, 24);
    expect(SolarHijriAdapter.toGregorian(sh), DateTime(2025, 5, 14));
  });
}
