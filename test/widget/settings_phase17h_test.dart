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
  final tempDir = Directory.systemTemp.createTempSync('settings_17h_');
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

  testWidgets('settings shows grouped sections + all 8 keys still resolve', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(1080, 2400));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(_buildApp(dssDb: dssDb, userDb: userDb));
    await tester.pumpAndSettle();
    await _goTo(tester, '/settings');

    // Section headers (uppercased by the screen).
    expect(find.text('PREFERENCES'), findsOneWidget);
    expect(find.text('NOTIFICATIONS & SECURITY'), findsOneWidget);
    expect(find.text('DATA'), findsOneWidget);

    // All 8 existing settings keys still resolve.
    expect(find.byKey(const Key('settings.list')), findsOneWidget);
    expect(find.byKey(const Key('settings.language')), findsOneWidget);
    expect(find.byKey(const Key('settings.themeMode')), findsOneWidget);
    expect(find.byKey(const Key('settings.highContrast')), findsOneWidget);
    expect(find.byKey(const Key('settings.textScale')), findsOneWidget);
    expect(find.byKey(const Key('settings.notifications')), findsOneWidget);
    expect(find.byKey(const Key('settings.pin')), findsOneWidget);
    expect(find.byKey(const Key('settings.backup')), findsOneWidget);
    expect(find.byKey(const Key('settings.exportEvalCsv')), findsOneWidget);
  });
}
