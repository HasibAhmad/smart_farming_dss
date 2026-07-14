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
  final tempDir = Directory.systemTemp.createTempSync('planner_widget_test_');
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

  Future<void> pumpTall(WidgetTester tester, Widget child) async {
    await tester.binding.setSurfaceSize(const Size(1080, 2400));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(child);
    await tester.pumpAndSettle();
  }

  testWidgets('form renders all input fields', (tester) async {
    await pumpTall(tester, _harness(dssDb: dssDb, userDb: userDb));

    expect(find.byKey(const Key('planner.cropPicker')), findsOneWidget);
    expect(find.byKey(const Key('planner.areaField')), findsOneWidget);
    expect(find.byKey(const Key('planner.provincePicker')), findsOneWidget);
    expect(find.byKey(const Key('planner.soilPicker')), findsOneWidget);
    expect(find.byKey(const Key('planner.previousCropPicker')), findsOneWidget);
    expect(find.byKey(const Key('planner.generate')), findsOneWidget);
  });

  testWidgets(
    'generate is always enabled (Phase 16.3 — surfaces validation errors '
    'instead of being silently disabled)',
    (tester) async {
      await pumpTall(tester, _harness(dssDb: dssDb, userDb: userDb));
      final btn = tester.widget<FilledButton>(
        find.byKey(const Key('planner.generate')),
      );
      expect(btn.onPressed, isNotNull);
    },
  );

  testWidgets(
    'state surfaces a Recommendation after generate is run via controller',
    (tester) async {
      await pumpTall(tester, _harness(dssDb: dssDb, userDb: userDb));

      // Drive the controller directly — the dropdown UI is hard to fully
      // exercise from a widget test (the Material dropdown overlay needs a
      // tap-then-pump cycle that flutter_test handles inconsistently across
      // platforms). The controller path is the contract that matters.
      final container = ProviderScope.containerOf(
        tester.element(find.byType(FertilizerPlannerScreen)),
      );
      final controller = container.read(plannerControllerProvider.notifier);
      // ignore: cascade_invocations
      controller.update((f) {
        f
          ..cropId = 1
          ..areaJerib = 5
          ..climateZone = ClimateZone.temperate;
      });
      // ignore: cascade_invocations
      await controller.generate();

      await tester.pumpAndSettle();
      expect(find.byKey(const Key('recommendation.card')), findsOneWidget);
    },
  );
}
