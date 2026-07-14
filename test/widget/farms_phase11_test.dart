import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'package:smart_farming_dss/app/providers.dart';
import 'package:smart_farming_dss/app/router.dart';
import 'package:smart_farming_dss/core/i18n/fallback_cupertino_delegate.dart';
import 'package:smart_farming_dss/core/i18n/locale_provider.dart';
import 'package:smart_farming_dss/data/db/dss_database.dart';
import 'package:smart_farming_dss/data/db/user_state_database.dart';
import 'package:smart_farming_dss/features/onboarding/onboarding_completed_provider.dart';
import 'package:smart_farming_dss/l10n/generated/app_localizations.dart';

class _OnboardingDone extends OnboardingCompletedNotifier {
  @override
  Future<bool> build() async => true;
}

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
  final tempDir = Directory.systemTemp.createTempSync('farms_widget_test_');
  final tempDb = File('${tempDir.path}/dss.db')
    ..writeAsBytesSync(source.readAsBytesSync());
  return DssDatabase.openFile(tempDb);
}

Widget _buildApp({
  required DssDatabase dssDb,
  required UserStateDatabase userDb,
}) {
  return ProviderScope(
    overrides: [
      dssDatabaseProvider.overrideWithValue(dssDb),
      userStateDatabaseProvider.overrideWithValue(userDb),
      localeProvider.overrideWith(() => _FixedLocale(const Locale('en'))),
      onboardingCompletedProvider.overrideWith(_OnboardingDone.new),
    ],
    child: Consumer(
      builder: (context, ref, _) => MaterialApp.router(
        locale: ref.watch(localeProvider),
        supportedLocales: supportedLocales,
        localizationsDelegates: const [
          AppL10n.delegate,
          ...fallbackLocalizationDelegates,
        ],
        routerConfig: ref.watch(routerProvider),
      ),
    ),
  );
}

Future<int> _seedFarm(UserStateDatabase userDb) {
  return userDb
      .into(userDb.farms)
      .insert(
        FarmsCompanion.insert(
          name: 'West Plot',
          provinceId: 1,
          areaJerib: 4,
          soilTypeId: 2,
        ),
      );
}

Future<void> _goTo(WidgetTester tester, String path) async {
  // Read the router directly from the provider container — using
  // GoRouter.of(context) requires a descendant context which we don't have
  // before navigating away from the initial route.
  final container = ProviderScope.containerOf(
    tester.element(find.byType(MaterialApp)),
  );
  container.read(routerProvider).go(path);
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

  Future<void> pumpTall(WidgetTester tester, Widget child) async {
    await tester.binding.setSurfaceSize(const Size(1080, 2400));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(child);
    await tester.pumpAndSettle();
  }

  testWidgets('farms list shows the empty state when no farms exist', (
    tester,
  ) async {
    await pumpTall(tester, _buildApp(dssDb: dssDb, userDb: userDb));
    await _goTo(tester, '/farms');
    expect(find.byKey(const Key('farms.empty.cta')), findsOneWidget);
    expect(find.byKey(const Key('farms.list')), findsNothing);
  });

  testWidgets('farms list renders one card per farm', (tester) async {
    await _seedFarm(userDb);
    await pumpTall(tester, _buildApp(dssDb: dssDb, userDb: userDb));
    await _goTo(tester, '/farms');
    expect(find.byKey(const Key('farms.list')), findsOneWidget);
    expect(find.text('West Plot'), findsOneWidget);
  });

  testWidgets('farm detail renders four tabs', (tester) async {
    final id = await _seedFarm(userDb);
    await pumpTall(tester, _buildApp(dssDb: dssDb, userDb: userDb));
    await _goTo(tester, '/farms/$id');
    expect(find.byKey(const Key('farm.tabs')), findsOneWidget);
    final inTabs = find.descendant(
      of: find.byType(Tab),
      matching: find.byType(Text),
    );
    expect(inTabs, findsNWidgets(4));
  });

  testWidgets('diary tab shows the FAB even when empty', (tester) async {
    final id = await _seedFarm(userDb);
    await pumpTall(tester, _buildApp(dssDb: dssDb, userDb: userDb));
    await _goTo(tester, '/farms/$id');
    await tester.tap(
      find.descendant(of: find.byType(Tab), matching: find.text('Diary')),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('diary.add')), findsOneWidget);
  });

  testWidgets('notes tab field renders for typing', (tester) async {
    final id = await _seedFarm(userDb);
    await pumpTall(tester, _buildApp(dssDb: dssDb, userDb: userDb));
    await _goTo(tester, '/farms/$id');
    await tester.tap(
      find.descendant(of: find.byType(Tab), matching: find.text('Notes')),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('notes.field')), findsOneWidget);
  });
}
