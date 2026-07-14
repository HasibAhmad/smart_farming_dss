// ignore_for_file: avoid_redundant_argument_values, cascade_invocations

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
import 'package:smart_farming_dss/domain/entities/climate_zone.dart';
import 'package:smart_farming_dss/features/plan/fertilizer_planner/fertilizer_planner_screen.dart';
import 'package:smart_farming_dss/features/plan/fertilizer_planner/fertilizer_planner_state.dart';
import 'package:smart_farming_dss/l10n/generated/app_localizations.dart';

DssDatabase _openTempDss() {
  final source = File('assets/data/dss.db');
  if (!source.existsSync()) {
    fail('Bundled dss.db missing — run scripts/run_pipeline.sh first.');
  }
  final tempDir = Directory.systemTemp.createTempSync('rec_phase17d_');
  final tempDb = File('${tempDir.path}/dss.db')
    ..writeAsBytesSync(source.readAsBytesSync());
  return DssDatabase.openFile(tempDb);
}

class _FixedLocale extends LocaleNotifier {
  _FixedLocale(this._initial);
  final Locale _initial;
  @override
  Locale build() => _initial;
}

Widget _harness({
  required DssDatabase dssDb,
  required UserStateDatabase userDb,
}) {
  return ProviderScope(
    overrides: [
      dssDatabaseProvider.overrideWithValue(dssDb),
      userStateDatabaseProvider.overrideWithValue(userDb),
      todayProvider.overrideWithValue(
        const SolarHijriDate(year: 1404, month: 8, day: 15),
      ),
      localeProvider.overrideWith(() => _FixedLocale(const Locale('en'))),
    ],
    child: Consumer(
      builder: (context, ref, _) {
        return MaterialApp(
          locale: ref.watch(localeProvider),
          supportedLocales: supportedLocales,
          localizationsDelegates: const [
            AppL10n.delegate,
            ...fallbackLocalizationDelegates,
          ],
          home: const FertilizerPlannerScreen(),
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

  testWidgets('result card renders hero summary + numbered story sections', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(1080, 2400));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(_harness(dssDb: dssDb, userDb: userDb));
    await tester.pumpAndSettle();

    final container = ProviderScope.containerOf(
      tester.element(find.byType(FertilizerPlannerScreen)),
    );
    final controller = container.read(plannerControllerProvider.notifier);
    controller.update((f) {
      f
        ..cropId = 1
        ..areaJerib = 5
        ..climateZone = ClimateZone.temperate;
    });
    await controller.generate();
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('recommendation.card')), findsOneWidget);
    expect(find.byKey(const Key('rec.hero')), findsOneWidget);
    // Numbered story sections; at minimum fertilizer block produces #1.
    expect(find.byKey(const Key('rec.storySection.1')), findsOneWidget);
    // The Print action label replaced "Export PDF".
    expect(find.text('Print'), findsOneWidget);
  });
}
