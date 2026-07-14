// ignore_for_file: avoid_redundant_argument_values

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
  final tempDir = Directory.systemTemp.createTempSync('know_17f_');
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

  testWidgets('crop detail renders TabBar with 4 tabs', (tester) async {
    await tester.binding.setSurfaceSize(const Size(1080, 2400));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(_buildApp(dssDb: dssDb, userDb: userDb));
    await tester.pumpAndSettle();
    await _goTo(tester, '/knowledge/crops/1');

    expect(find.byKey(const Key('cropDetail.list')), findsOneWidget);
    expect(find.byKey(const Key('cropDetail.tabs')), findsOneWidget);
    // 4 tabs render in the TabBar.
    expect(find.byType(Tab), findsNWidgets(4));
  });

  testWidgets('knowledge hub no longer shows the MAIL · FAO caption', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(1080, 2400));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(_buildApp(dssDb: dssDb, userDb: userDb));
    await tester.pumpAndSettle();
    await _goTo(tester, '/knowledge');

    expect(find.text('MAIL · FAO'), findsNothing);
    expect(find.byKey(const Key('knowHub.grid')), findsOneWidget);
    expect(find.byKey(const Key('knowledge.search.input')), findsOneWidget);
  });
}
