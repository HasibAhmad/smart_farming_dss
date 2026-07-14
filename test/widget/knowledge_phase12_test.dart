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

/// Phase 16.2 — Tests pump the real router which now redirects to
/// `/onboarding` until the flag is set. Force "completed" so tests
/// can navigate straight to feature screens.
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
  final tempDir = Directory.systemTemp.createTempSync('know_widget_test_');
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

Future<void> _goTo(WidgetTester tester, String path) async {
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

  testWidgets('knowledge hub renders all five tiles', (tester) async {
    await pumpTall(tester, _buildApp(dssDb: dssDb, userDb: userDb));
    await _goTo(tester, '/knowledge');
    expect(find.byKey(const Key('knowHub.crops')), findsOneWidget);
    expect(find.byKey(const Key('knowHub.fertilizer')), findsOneWidget);
    expect(find.byKey(const Key('knowHub.soil')), findsOneWidget);
    expect(find.byKey(const Key('knowHub.rotation')), findsOneWidget);
    expect(find.byKey(const Key('knowHub.glossary')), findsOneWidget);
  });

  testWidgets('crop catalog list renders with seeded crops', (tester) async {
    await pumpTall(tester, _buildApp(dssDb: dssDb, userDb: userDb));
    await _goTo(tester, '/knowledge/crops');
    expect(find.byKey(const Key('catalog.list')), findsOneWidget);
    expect(find.byKey(const Key('catalog.search')), findsOneWidget);
  });

  testWidgets('crop detail page renders for crop id 1', (tester) async {
    await pumpTall(tester, _buildApp(dssDb: dssDb, userDb: userDb));
    await _goTo(tester, '/knowledge/crops/1');
    expect(find.byKey(const Key('cropDetail.list')), findsOneWidget);
  });

  testWidgets('fertilizer guide renders all four cards', (tester) async {
    await pumpTall(tester, _buildApp(dssDb: dssDb, userDb: userDb));
    await _goTo(tester, '/knowledge/fertilizer');
    expect(find.byKey(const Key('fert.urea')), findsOneWidget);
    expect(find.byKey(const Key('fert.dap')), findsOneWidget);
    expect(find.byKey(const Key('fert.npk')), findsOneWidget);
    expect(find.byKey(const Key('fert.organic')), findsOneWidget);
  });

  testWidgets('soil guide opens quiz on CTA tap', (tester) async {
    await pumpTall(tester, _buildApp(dssDb: dssDb, userDb: userDb));
    await _goTo(tester, '/knowledge/soil');
    expect(find.byKey(const Key('soil.openQuiz')), findsOneWidget);
    await tester.tap(find.byKey(const Key('soil.openQuiz')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('soil.quiz.list')), findsOneWidget);
  });

  testWidgets('insights tabs render', (tester) async {
    await pumpTall(tester, _buildApp(dssDb: dssDb, userDb: userDb));
    await _goTo(tester, '/insights');
    expect(find.byKey(const Key('insights.tabs')), findsOneWidget);
  });
}
