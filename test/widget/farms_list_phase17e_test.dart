// ignore_for_file: avoid_redundant_argument_values

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'package:smart_farming_dss/app/providers.dart';
import 'package:smart_farming_dss/core/i18n/fallback_cupertino_delegate.dart';
import 'package:smart_farming_dss/core/i18n/locale_provider.dart';
import 'package:smart_farming_dss/data/db/dss_database.dart';
import 'package:smart_farming_dss/data/db/user_state_database.dart';
import 'package:smart_farming_dss/features/farms/farms_list_screen.dart';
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
  final tempDir = Directory.systemTemp.createTempSync('farms_list_17e_');
  final tempDb = File('${tempDir.path}/dss.db')
    ..writeAsBytesSync(source.readAsBytesSync());
  return DssDatabase.openFile(tempDb);
}

Widget _harness({
  required DssDatabase dssDb,
  required UserStateDatabase userDb,
}) {
  return ProviderScope(
    overrides: [
      dssDatabaseProvider.overrideWithValue(dssDb),
      userStateDatabaseProvider.overrideWithValue(userDb),
      localeProvider.overrideWith(() => _FixedLocale(const Locale('en'))),
    ],
    child: Consumer(
      builder: (context, ref, _) => MaterialApp(
        locale: ref.watch(localeProvider),
        supportedLocales: supportedLocales,
        localizationsDelegates: const [
          AppL10n.delegate,
          ...fallbackLocalizationDelegates,
        ],
        home: const FarmsListScreen(),
      ),
    ),
  );
}

Future<int> _seedFarm(UserStateDatabase userDb, {String name = 'West Plot'}) {
  return userDb
      .into(userDb.farms)
      .insert(
        FarmsCompanion.insert(
          name: name,
          provinceId: 1,
          areaJerib: 4,
          soilTypeId: 2,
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

  testWidgets('empty state shows the get-started CTA', (tester) async {
    await tester.binding.setSurfaceSize(const Size(1080, 2400));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(_harness(dssDb: dssDb, userDb: userDb));
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('farms.empty.cta')), findsOneWidget);
    expect(find.byKey(const Key('farms.list')), findsNothing);
  });

  testWidgets('list renders a hero card with active pill on the active farm', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(1080, 2400));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final id = await _seedFarm(userDb);

    await tester.pumpWidget(_harness(dssDb: dssDb, userDb: userDb));
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('farms.list')), findsOneWidget);
    expect(find.byKey(Key('farms.card.$id')), findsOneWidget);
    expect(find.text('West Plot'), findsOneWidget);
    // EarthyTag uppercases the active label.
    expect(find.text('ACTIVE'), findsOneWidget);
    // "Last activity: …" line renders on the card (no diary entries yet).
    expect(find.textContaining('No activity yet'), findsOneWidget);
  });
}
