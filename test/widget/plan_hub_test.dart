import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import 'package:smart_farming_dss/core/i18n/fallback_cupertino_delegate.dart';
import 'package:smart_farming_dss/core/i18n/locale_provider.dart';
import 'package:smart_farming_dss/features/plan/plan_hub_screen.dart';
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
      GoRoute(path: '/plan', builder: (_, __) => const PlanHubScreen()),
      // Stub destinations so tap-routes don't 404 in the test.
      GoRoute(
        path: '/plan/fertilizer',
        builder: (_, __) => const Scaffold(body: Text('FERT')),
      ),
      GoRoute(
        path: '/plan/rotation',
        builder: (_, __) => const Scaffold(body: Text('ROT')),
      ),
      GoRoute(
        path: '/plan/now',
        builder: (_, __) => const Scaffold(body: Text('NOW')),
      ),
      GoRoute(
        path: '/plan/best',
        builder: (_, __) => const Scaffold(body: Text('BEST')),
      ),
    ],
  );
  return ProviderScope(
    overrides: [
      localeProvider.overrideWith(() => _FixedLocale(const Locale('en'))),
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

void main() {
  testWidgets('all four tool tiles render', (tester) async {
    await tester.binding.setSurfaceSize(const Size(1080, 2400));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(_harness());
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('planHub.fertilizer')), findsOneWidget);
    expect(find.byKey(const Key('planHub.rotation')), findsOneWidget);
    expect(find.byKey(const Key('planHub.now')), findsOneWidget);
    expect(find.byKey(const Key('planHub.best')), findsOneWidget);
  });

  testWidgets('tapping the rotation tile navigates to /plan/rotation', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(1080, 2400));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(_harness());
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('planHub.rotation')));
    await tester.pumpAndSettle();
    expect(find.text('ROT'), findsOneWidget);
  });
}
