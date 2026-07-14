// Phase 16.2 widget tests — first launch shows OnboardingScreen until
// the user taps "Skip" or "Get started"; subsequent cold starts skip
// straight to Today.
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

DssDatabase _openTempDss() {
  final source = File('assets/data/dss.db');
  if (!source.existsSync()) {
    fail('Bundled dss.db missing — run scripts/run_pipeline.sh first.');
  }
  final tempDir = Directory.systemTemp.createTempSync('onboarding_test_');
  final tempDb = File('${tempDir.path}/dss.db')
    ..writeAsBytesSync(source.readAsBytesSync());
  return DssDatabase.openFile(tempDb);
}

ProviderContainer _container({
  required DssDatabase dssDb,
  required UserStateDatabase userDb,
}) {
  return ProviderContainer(
    overrides: [
      dssDatabaseProvider.overrideWithValue(dssDb),
      userStateDatabaseProvider.overrideWithValue(userDb),
      localeProvider.overrideWith(() => _FixedLocale(const Locale('en'))),
    ],
  );
}

Widget _appFromContainer(ProviderContainer container) {
  return UncontrolledProviderScope(
    container: container,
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

  testWidgets('fresh install lands on the onboarding carousel', (tester) async {
    await tester.binding.setSurfaceSize(const Size(1080, 2400));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final container = _container(dssDb: dssDb, userDb: userDb);
    addTearDown(container.dispose);

    await tester.pumpWidget(_appFromContainer(container));
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('onboarding.pages')), findsOneWidget);
    expect(find.byKey(const Key('onboarding.cta')), findsOneWidget);
  });

  testWidgets('Skip flips the flag and routes to Today', (tester) async {
    await tester.binding.setSurfaceSize(const Size(1080, 2400));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final container = _container(dssDb: dssDb, userDb: userDb);
    addTearDown(container.dispose);

    await tester.pumpWidget(_appFromContainer(container));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('onboarding.skip')));
    await tester.pumpAndSettle();

    // Onboarding gone; bottom-nav (Today is destination 0) appears.
    expect(find.byKey(const Key('onboarding.pages')), findsNothing);
    expect(find.byKey(const Key('app.bottomNav')), findsOneWidget);

    // Flag persisted to the user-state DB.
    final flag = await container
        .read(appSettingsRepositoryProvider)
        .get(onboardingCompletedKey);
    expect(flag, 'true');
  });
}
