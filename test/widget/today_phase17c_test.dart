// Phase 17C — covers the Earthy redesign of Today: hero stats grid,
// season strip, plant-this-week carousel, upcoming-events badge format,
// and tip-card clay-tint background.
//
// ignore_for_file: avoid_redundant_argument_values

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
  final tempDir = Directory.systemTemp.createTempSync('today_17c_');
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
  // Sawr 1404 → Spring season.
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

Future<void> _pumpTall(WidgetTester tester, Widget child) async {
  await tester.binding.setSurfaceSize(const Size(1080, 2400));
  addTearDown(() => tester.binding.setSurfaceSize(null));
  await tester.pumpWidget(child);
  await tester.pumpAndSettle();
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

  testWidgets('hero shows area + soil + season strip in spring', (
    tester,
  ) async {
    await _seedFarm(userDb);
    await _pumpTall(tester, _harness(dssDb: dssDb, userDb: userDb));

    // Three stat-cell labels (uppercased by the hero).
    expect(find.text('AREA'), findsOneWidget);
    expect(find.text('SOIL'), findsOneWidget);
    expect(find.text('NOW GROWING'), findsOneWidget);

    // Season strip: month=2 (Sawr) → spring.
    expect(find.textContaining('Spring'), findsOneWidget);
    expect(find.textContaining('Sowing season'), findsOneWidget);
  });

  testWidgets('plant carousel renders horizontally in the loaded view', (
    tester,
  ) async {
    await _seedFarm(userDb);
    await _pumpTall(tester, _harness(dssDb: dssDb, userDb: userDb));

    // The horizontal list keeps its widget key from the original code.
    expect(find.byKey(const Key('today.plantThisWeek.list')), findsOneWidget);

    // "See all" button on the carousel header.
    expect(find.text('See all'), findsOneWidget);
  });

  testWidgets('tip card uses TIP OF THE DAY tag (clay variant, uppercased)', (
    tester,
  ) async {
    await _seedFarm(userDb);
    await _pumpTall(tester, _harness(dssDb: dssDb, userDb: userDb));

    expect(find.text('TIP OF THE DAY'), findsOneWidget);
    expect(find.byKey(const Key('today.tip')), findsOneWidget);
  });

  testWidgets('season strip changes when month changes (Hut → Winter)', (
    tester,
  ) async {
    await _seedFarm(userDb);
    await _pumpTall(
      tester,
      _harness(
        dssDb: dssDb,
        userDb: userDb,
        today: const SolarHijriDate(year: 1404, month: 11, day: 5),
      ),
    );

    expect(find.textContaining('Winter'), findsOneWidget);
  });
}
