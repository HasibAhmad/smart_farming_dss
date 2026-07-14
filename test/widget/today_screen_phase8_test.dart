import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'package:smart_farming_dss/app/providers.dart';
import 'package:smart_farming_dss/core/date/today_provider.dart';
import 'package:smart_farming_dss/core/i18n/fallback_cupertino_delegate.dart';
import 'package:smart_farming_dss/core/i18n/locale_provider.dart';
import 'package:smart_farming_dss/data/db/dss_database.dart';
import 'package:smart_farming_dss/data/db/user_state_database.dart';
import 'package:smart_farming_dss/domain/dss/solar_hijri_date.dart';
import 'package:smart_farming_dss/features/today/today_screen.dart';
import 'package:smart_farming_dss/l10n/generated/app_localizations.dart';

class _FixedLocale extends LocaleNotifier {
  _FixedLocale(this._initial);
  final Locale _initial;
  @override
  Locale build() => _initial;
}

DssDatabase _openTempDss() {
  final source = File('assets/data/dss.db');
  if (!source.existsSync()) {
    fail('Bundled dss.db missing — run scripts/run_pipeline.sh first.');
  }
  final tempDir = Directory.systemTemp.createTempSync('today_widget_test_');
  final tempDb = File('${tempDir.path}/dss.db')
    ..writeAsBytesSync(source.readAsBytesSync());
  return DssDatabase.openFile(tempDb);
}

Future<void> _seedFarm(UserStateDatabase userDb) async {
  await userDb
      .into(userDb.farms)
      .insert(
        FarmsCompanion.insert(
          name: 'Demo Farm',
          provinceId: 1,
          areaJerib: 5,
          soilTypeId: 2,
        ),
      );
}

Widget _harness({
  required DssDatabase dssDb,
  required UserStateDatabase userDb,
  Locale locale = const Locale('en'),
  SolarHijriDate today = const SolarHijriDate(year: 1404, month: 2, day: 24),
}) {
  return ProviderScope(
    overrides: [
      dssDatabaseProvider.overrideWithValue(dssDb),
      userStateDatabaseProvider.overrideWithValue(userDb),
      todayProvider.overrideWithValue(today),
      localeProvider.overrideWith(() => _FixedLocale(locale)),
    ],
    child: Consumer(
      builder: (context, ref, _) {
        final loc = ref.watch(localeProvider);
        return MaterialApp(
          locale: loc,
          supportedLocales: supportedLocales,
          localizationsDelegates: const [
            AppL10n.delegate,
            ...fallbackLocalizationDelegates,
          ],
          home: const TodayScreen(),
        );
      },
    ),
  );
}

void main() {
  setUpAll(initializeDateFormatting);

  late DssDatabase dssDb;
  late UserStateDatabase userDb;

  setUp(() {
    dssDb = _openTempDss();
    userDb = UserStateDatabase.inMemory();
  });

  tearDown(() async {
    await dssDb.close();
    await userDb.close();
  });

  // The Today screen is a long ListView. Default 800-px tester surface
  // leaves later cards off-screen and they never enter the widget tree.
  // Make the viewport tall enough to render all six blocks at once.
  Future<void> pumpTall(WidgetTester tester, Widget child) async {
    await tester.binding.setSurfaceSize(const Size(1080, 2400));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(child);
    await tester.pumpAndSettle();
  }

  // --- Empty state ----------------------------------------------------------

  testWidgets('empty state appears when no farms exist', (tester) async {
    await pumpTall(tester, _harness(dssDb: dssDb, userDb: userDb));

    expect(find.byKey(const Key('today.empty.title')), findsOneWidget);
    expect(find.byKey(const Key('today.empty.cta')), findsOneWidget);
    expect(find.text('No farms yet'), findsOneWidget);
  });

  // --- Loaded state ---------------------------------------------------------

  testWidgets('loaded state renders farm name + bilingual date', (
    tester,
  ) async {
    await _seedFarm(userDb);

    await pumpTall(tester, _harness(dssDb: dssDb, userDb: userDb));

    expect(find.byKey(const Key('today.farmName')), findsOneWidget);
    expect(find.text('Demo Farm'), findsOneWidget);

    final dateLabel = tester.widget<Text>(
      find.byKey(const Key('today.dateLabel')),
    );
    expect(dateLabel.data, contains('24 Sawr 1404'));
    expect(dateLabel.data, contains('2025'));

    expect(find.text('What can I plant this week?'), findsOneWidget);
    expect(find.text('Upcoming events (next 14 days)'), findsOneWidget);
    // Phase 17C: tip-of-day title moved into an EarthyTag (uppercased).
    expect(find.text('TIP OF THE DAY'), findsOneWidget);
    expect(find.byKey(const Key('today.tip')), findsOneWidget);
  });

  // --- Directionality (RTL flips) ------------------------------------------

  testWidgets('Dari locale resolves Directionality.rtl', (tester) async {
    await pumpTall(
      tester,
      _harness(dssDb: dssDb, userDb: userDb, locale: const Locale('fa', 'AF')),
    );
    final dir = Directionality.of(tester.element(find.byType(Scaffold)));
    expect(dir, TextDirection.rtl);
  });

  testWidgets('Pashto locale resolves Directionality.rtl', (tester) async {
    await pumpTall(
      tester,
      _harness(dssDb: dssDb, userDb: userDb, locale: const Locale('ps', 'AF')),
    );
    final dir = Directionality.of(tester.element(find.byType(Scaffold)));
    expect(dir, TextDirection.rtl);
  });

  testWidgets('English locale resolves Directionality.ltr', (tester) async {
    await pumpTall(tester, _harness(dssDb: dssDb, userDb: userDb));
    final dir = Directionality.of(tester.element(find.byType(Scaffold)));
    expect(dir, TextDirection.ltr);
  });

  // --- Bilingual date in Dari ----------------------------------------------

  testWidgets('Today renders Eastern digits + Dari month in Dari', (
    tester,
  ) async {
    await _seedFarm(userDb);
    await pumpTall(
      tester,
      _harness(dssDb: dssDb, userDb: userDb, locale: const Locale('fa', 'AF')),
    );
    final label = tester.widget<Text>(find.byKey(const Key('today.dateLabel')));
    expect(label.data, contains('۲۴'));
    expect(label.data, contains('ثور'));
    expect(label.data, contains('۱۴۰۴'));
  });

  // --- Tip text resolves ----------------------------------------------------

  testWidgets('tip block displays a non-empty tip in the loaded state', (
    tester,
  ) async {
    await _seedFarm(userDb);
    await pumpTall(tester, _harness(dssDb: dssDb, userDb: userDb));
    final tip = tester.widget<Text>(find.byKey(const Key('today.tip')));
    expect(tip.data, isNotNull);
    expect(tip.data!.length, greaterThan(0));
  });
}
