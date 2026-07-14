// Phase 16.1 widget tests — verify the bottom-nav shell renders all
// five primary destinations and that tapping each one switches branches.
//
// ignore_for_file: avoid_redundant_argument_values

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:smart_farming_dss/app/providers.dart';
import 'package:smart_farming_dss/app/router.dart';
import 'package:smart_farming_dss/core/i18n/fallback_cupertino_delegate.dart';
import 'package:smart_farming_dss/core/i18n/locale_provider.dart';
import 'package:smart_farming_dss/data/db/dss_database.dart';
import 'package:smart_farming_dss/data/db/user_state_database.dart';
import 'package:smart_farming_dss/features/onboarding/onboarding_completed_provider.dart';
import 'package:smart_farming_dss/l10n/generated/app_localizations.dart';

class _FixedLocale extends LocaleNotifier {
  _FixedLocale(this._initial);
  final Locale _initial;
  @override
  Locale build() => _initial;
}

class _OnboardingDone extends OnboardingCompletedNotifier {
  @override
  Future<bool> build() async => true;
}

DssDatabase _openTempDss() {
  final source = File('assets/data/dss.db');
  if (!source.existsSync()) {
    fail('Bundled dss.db missing — run scripts/run_pipeline.sh first.');
  }
  final tempDir = Directory.systemTemp.createTempSync('shell_widget_test_');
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

void main() {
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

  testWidgets('bottom nav exposes five primary destinations', (tester) async {
    await tester.binding.setSurfaceSize(const Size(1080, 2400));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(_buildApp(dssDb: dssDb, userDb: userDb));
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('app.bottomNav')), findsOneWidget);
    expect(find.byType(NavigationDestination), findsNWidgets(5));
  });

  testWidgets('tapping the Plan destination navigates to PlanHub', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(1080, 2400));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(_buildApp(dssDb: dssDb, userDb: userDb));
    await tester.pumpAndSettle();

    // Plan is destination index 1 (Today=0, Plan=1, Farms=2, …).
    final plan = find.descendant(
      of: find.byKey(const Key('app.bottomNav')),
      matching: find.byType(NavigationDestination),
    );
    await tester.tap(plan.at(1));
    await tester.pumpAndSettle();

    // PlanHub renders its four tool tiles.
    expect(find.byKey(const Key('planHub.fertilizer')), findsOneWidget);
  });
}
