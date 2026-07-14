// ignore_for_file: avoid_redundant_argument_values

import 'dart:io';

import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'package:smart_farming_dss/app/providers.dart';
import 'package:smart_farming_dss/core/i18n/fallback_cupertino_delegate.dart';
import 'package:smart_farming_dss/core/i18n/locale_provider.dart';
import 'package:smart_farming_dss/data/db/dss_database.dart';
import 'package:smart_farming_dss/data/db/user_state_database.dart';
import 'package:smart_farming_dss/features/notifications_center/notifications_center_screen.dart';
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
  final tempDir = Directory.systemTemp.createTempSync('notif_17h_');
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
        home: const NotificationsCenterScreen(),
      ),
    ),
  );
}

Future<void> _seedNotification(
  UserStateDatabase userDb, {
  required String kind,
  required DateTime scheduledFor,
}) {
  return userDb
      .into(userDb.notificationsLog)
      .insert(
        NotificationsLogCompanion.insert(
          farmId: const Value.absent(),
          kind: kind,
          scheduledFor: scheduledFor,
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

  testWidgets('notifications group entries by Today / This week / Earlier', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(1080, 2400));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    await _seedNotification(userDb, kind: 'sowOpensToday', scheduledFor: today);
    await _seedNotification(
      userDb,
      kind: 'sowOpensSoon',
      scheduledFor: today.subtract(const Duration(days: 3)),
    );
    await _seedNotification(
      userDb,
      kind: 'harvestStarts',
      scheduledFor: today.subtract(const Duration(days: 30)),
    );

    await tester.pumpWidget(_harness(dssDb: dssDb, userDb: userDb));
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('notifications.list')), findsOneWidget);
    // Group captions are uppercased by the screen.
    expect(find.text('TODAY'), findsOneWidget);
    expect(find.text('THIS WEEK'), findsOneWidget);
    expect(find.text('EARLIER'), findsOneWidget);
  });
}
