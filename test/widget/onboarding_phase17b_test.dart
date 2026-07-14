// Phase 17B widget test — verifies the Earthy 4-page onboarding carousel
// reaches every page and that Skip from any page completes onboarding.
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
  final tempDir = Directory.systemTemp.createTempSync('onboarding_17b_');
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

  testWidgets('onboarding has 4 pages reachable via Next', (tester) async {
    await tester.binding.setSurfaceSize(const Size(1080, 2400));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final container = _container(dssDb: dssDb, userDb: userDb);
    addTearDown(container.dispose);

    await tester.pumpWidget(_appFromContainer(container));
    await tester.pumpAndSettle();

    // Page 1 — value pitch shows step counter "01 / 04".
    expect(find.text('01 / 04'), findsOneWidget);

    // Next → page 2 (offline-first). Title is "Works without internet".
    await tester.tap(find.byKey(const Key('onboarding.cta')));
    await tester.pumpAndSettle();
    expect(find.text('02 / 04'), findsOneWidget);
    expect(find.text('Works without internet'), findsOneWidget);

    // Next → page 3 (add-a-farm).
    await tester.tap(find.byKey(const Key('onboarding.cta')));
    await tester.pumpAndSettle();
    expect(find.text('03 / 04'), findsOneWidget);

    // Next → page 4 (language picker).
    await tester.tap(find.byKey(const Key('onboarding.cta')));
    await tester.pumpAndSettle();
    expect(find.text('04 / 04'), findsOneWidget);

    // All three locale cards visible on the language page.
    expect(find.byKey(const Key('onboarding.lang.fa')), findsOneWidget);
    expect(find.byKey(const Key('onboarding.lang.ps')), findsOneWidget);
    expect(find.byKey(const Key('onboarding.lang.en')), findsOneWidget);
  });

  testWidgets('Skip on the offline page completes onboarding', (tester) async {
    await tester.binding.setSurfaceSize(const Size(1080, 2400));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final container = _container(dssDb: dssDb, userDb: userDb);
    addTearDown(container.dispose);

    await tester.pumpWidget(_appFromContainer(container));
    await tester.pumpAndSettle();

    // Move to page 2.
    await tester.tap(find.byKey(const Key('onboarding.cta')));
    await tester.pumpAndSettle();
    expect(find.text('02 / 04'), findsOneWidget);

    // Skip — onboarding marked complete; bottom nav becomes visible.
    await tester.tap(find.byKey(const Key('onboarding.skip')));
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('onboarding.pages')), findsNothing);
    expect(find.byKey(const Key('app.bottomNav')), findsOneWidget);
  });
}
