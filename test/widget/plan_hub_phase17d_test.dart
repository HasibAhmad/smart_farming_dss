// ignore_for_file: avoid_redundant_argument_values

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import 'package:smart_farming_dss/core/i18n/fallback_cupertino_delegate.dart';
import 'package:smart_farming_dss/core/i18n/locale_provider.dart';
import 'package:smart_farming_dss/features/plan/plan_hub_screen.dart';
import 'package:smart_farming_dss/features/today/active_farm_provider.dart';
import 'package:smart_farming_dss/l10n/generated/app_localizations.dart';

class _FixedLocale extends LocaleNotifier {
  _FixedLocale(this._initial);
  final Locale _initial;
  @override
  Locale build() => _initial;
}

Widget _harness() {
  final router = GoRouter(
    initialLocation: '/plan',
    routes: [
      GoRoute(path: '/plan', builder: (_, _) => const PlanHubScreen()),
      GoRoute(
        path: '/plan/fertilizer',
        builder: (_, _) => const Scaffold(body: Text('FERT')),
      ),
      GoRoute(
        path: '/plan/rotation',
        builder: (_, _) => const Scaffold(body: Text('ROT')),
      ),
      GoRoute(
        path: '/plan/now',
        builder: (_, _) => const Scaffold(body: Text('NOW')),
      ),
      GoRoute(
        path: '/plan/best',
        builder: (_, _) => const Scaffold(body: Text('BEST')),
      ),
    ],
  );
  return ProviderScope(
    overrides: [
      localeProvider.overrideWith(() => _FixedLocale(const Locale('en'))),
      // Avoid touching the real DB by short-circuiting active-farm.
      activeFarmProvider.overrideWith((ref) async => null),
    ],
    child: MaterialApp.router(
      supportedLocales: supportedLocales,
      localizationsDelegates: const [
        AppL10n.delegate,
        ...fallbackLocalizationDelegates,
      ],
      routerConfig: router,
    ),
  );
}

Future<void> _pumpTall(WidgetTester tester, Widget child) async {
  await tester.binding.setSurfaceSize(const Size(1080, 2400));
  addTearDown(() => tester.binding.setSurfaceSize(null));
  await tester.pumpWidget(child);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('4 tone tiles render (no featured strip)', (tester) async {
    await _pumpTall(tester, _harness());
    expect(find.byKey(const Key('planHub.featured')), findsNothing);
    expect(find.byKey(const Key('planHub.fertilizer')), findsOneWidget);
    expect(find.byKey(const Key('planHub.rotation')), findsOneWidget);
    expect(find.byKey(const Key('planHub.now')), findsOneWidget);
    expect(find.byKey(const Key('planHub.best')), findsOneWidget);
  });

  testWidgets('tapping the fertilizer tile navigates to the planner', (
    tester,
  ) async {
    await _pumpTall(tester, _harness());
    await tester.tap(find.byKey(const Key('planHub.fertilizer')));
    await tester.pumpAndSettle();
    expect(find.text('FERT'), findsOneWidget);
  });
}
