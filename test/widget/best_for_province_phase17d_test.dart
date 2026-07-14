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
import 'package:smart_farming_dss/features/plan/best_for_province/best_for_province_providers.dart';
import 'package:smart_farming_dss/features/plan/best_for_province/best_for_province_screen.dart';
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
  final tempDir = Directory.systemTemp.createTempSync('best_17d_');
  final tempDb = File('${tempDir.path}/dss.db')
    ..writeAsBytesSync(source.readAsBytesSync());
  return DssDatabase.openFile(tempDb);
}

Widget _harness({
  required DssDatabase dssDb,
  required UserStateDatabase userDb,
  int provinceId = 1,
}) {
  return ProviderScope(
    overrides: [
      dssDatabaseProvider.overrideWithValue(dssDb),
      userStateDatabaseProvider.overrideWithValue(userDb),
      bestForProvinceSelectedProvider.overrideWith((ref) => provinceId),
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
          home: const BestForProvinceScreen(),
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

  testWidgets('rankings are grouped under tier headers', (tester) async {
    await tester.binding.setSurfaceSize(const Size(1080, 2400));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(_harness(dssDb: dssDb, userDb: userDb));
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('bestForProvince.list')), findsOneWidget);
    // At least one of the tier slugs should resolve to a real group with
    // the bundled DB. Possible is the broadest, so safest to check.
    expect(
      find.byKey(const Key('bestForProvince.tier.possible')).evaluate().length +
          find.byKey(const Key('bestForProvince.tier.good')).evaluate().length +
          find
              .byKey(const Key('bestForProvince.tier.excellent'))
              .evaluate()
              .length,
      greaterThanOrEqualTo(1),
    );
  });
}
