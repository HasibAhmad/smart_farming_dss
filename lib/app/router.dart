import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:smart_farming_dss/app/scaffold_with_nav.dart';
import 'package:smart_farming_dss/core/logging/evaluation_logger.dart';
import 'package:smart_farming_dss/core/logging/evaluation_logger_provider.dart';
import 'package:smart_farming_dss/features/backup/backup_screen.dart';
import 'package:smart_farming_dss/features/farms/diary_entry_edit_screen.dart';
import 'package:smart_farming_dss/features/farms/farm_detail_screen.dart';
import 'package:smart_farming_dss/features/farms/farm_edit_screen.dart';
import 'package:smart_farming_dss/features/farms/farms_list_screen.dart';
import 'package:smart_farming_dss/features/insights/insights_screen.dart';
import 'package:smart_farming_dss/features/insights/province_profile_screen.dart';
import 'package:smart_farming_dss/features/knowledge/crop_catalog/crop_catalog_screen.dart';
import 'package:smart_farming_dss/features/knowledge/crop_catalog/crop_detail_screen.dart';
import 'package:smart_farming_dss/features/knowledge/fertilizer_guide/fertilizer_guide_screen.dart';
import 'package:smart_farming_dss/features/knowledge/glossary/glossary_screen.dart';
import 'package:smart_farming_dss/features/knowledge/knowledge_hub_screen.dart';
import 'package:smart_farming_dss/features/knowledge/rotation_principles/rotation_principles_screen.dart';
import 'package:smart_farming_dss/features/knowledge/soil_guide/soil_guide_screen.dart';
import 'package:smart_farming_dss/features/notifications_center/notifications_center_screen.dart';
import 'package:smart_farming_dss/features/onboarding/onboarding_completed_provider.dart';
import 'package:smart_farming_dss/features/onboarding/onboarding_screen.dart';
import 'package:smart_farming_dss/features/plan/best_for_province/best_for_province_screen.dart';
import 'package:smart_farming_dss/features/plan/fertilizer_planner/fertilizer_planner_screen.dart';
import 'package:smart_farming_dss/features/plan/plan_hub_screen.dart';
import 'package:smart_farming_dss/features/plan/plant_now/plant_now_screen.dart';
import 'package:smart_farming_dss/features/plan/rotation_advisor/rotation_advisor_screen.dart';
import 'package:smart_farming_dss/features/settings/lock_screen.dart';
import 'package:smart_farming_dss/features/settings/pin_lock.dart';
import 'package:smart_farming_dss/features/settings/settings_screen.dart';
import 'package:smart_farming_dss/features/today/today_screen.dart';

/// Phase 16.1 — App router built around a [StatefulShellRoute.indexedStack]
/// so the five primary sections (Today, Plan, Farms, Knowledge, Insights)
/// share a persistent NavigationBar and each keeps its own navigation
/// stack and scroll state when the user switches tabs.
///
/// Top-level utility surfaces (Onboarding, Settings, Notifications
/// Center, Backup) sit OUTSIDE the shell — they push as full-screen
/// pages on top of whatever tab is active, hiding the bottom nav.
///
/// Phase 16.2 — A `redirect` callback gates the first launch on the
/// `onboarding_completed` setting and bounces the user to /onboarding
/// until they finish the carousel.
final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    refreshListenable: _AppGateRefreshNotifier(ref),
    observers: [_ScreenViewedObserver(ref)],
    redirect: (context, state) {
      final loc = state.matchedLocation;
      // Don't bounce while loading — let the splash sit on the home
      // route briefly. Once the value resolves, the refreshListenable
      // re-runs this callback.
      final completedAsync = ref.read(onboardingCompletedProvider);
      final completed = completedAsync.maybeWhen(
        data: (v) => v,
        orElse: () => true, // assume done while loading; avoid a blink
      );
      if (!completed && loc != '/onboarding') return '/onboarding';
      if (completed && loc == '/onboarding') return '/';

      // PIN whole-app gate (Phase 18 v2 / issue 2). If a PIN is set and
      // this session hasn't unlocked, every route bounces to /lock. Stay
      // off this redirect while onboarding is still pending.
      if (!completed) return null;
      final pinEnabled = ref
          .read(pinEnabledProvider)
          .maybeWhen(data: (v) => v, orElse: () => false);
      final unlocked = ref.read(pinUnlockedProvider);
      if (pinEnabled && !unlocked && loc != '/lock') return '/lock';
      if ((!pinEnabled || unlocked) && loc == '/lock') return '/';
      return null;
    },
    routes: [
      // Top-level utility surfaces (no bottom nav).
      GoRoute(
        path: '/onboarding',
        name: 'onboarding',
        builder: (_, __) => const OnboardingScreen(),
      ),
      GoRoute(
        path: '/lock',
        name: 'lock',
        builder: (_, __) => const LockScreen(),
      ),
      GoRoute(
        path: '/settings',
        name: 'settings',
        builder: (_, __) => const SettingsScreen(),
      ),
      GoRoute(
        path: '/notifications',
        name: 'notifications',
        builder: (_, __) => const NotificationsCenterScreen(),
      ),
      GoRoute(
        path: '/backup',
        name: 'backup',
        builder: (_, __) => const BackupScreen(),
      ),

      // The five primary sections live inside a stateful shell.
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            ScaffoldWithNav(navigationShell: navigationShell),
        branches: [
          // 1 — Today
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/',
                name: 'today',
                builder: (_, __) => const TodayScreen(),
              ),
            ],
          ),

          // 2 — Plan (hub + four tools)
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/plan',
                name: 'planHub',
                builder: (_, __) => const PlanHubScreen(),
                routes: [
                  GoRoute(
                    path: 'fertilizer',
                    name: 'fertilizerPlanner',
                    builder: (_, state) => FertilizerPlannerScreen(
                      initialCropId: state.extra is int
                          ? state.extra! as int
                          : null,
                    ),
                  ),
                  GoRoute(
                    path: 'rotation',
                    name: 'rotationAdvisor',
                    builder: (_, __) => const RotationAdvisorScreen(),
                  ),
                  GoRoute(
                    path: 'now',
                    name: 'plantNow',
                    builder: (_, __) => const PlantNowScreen(),
                  ),
                  GoRoute(
                    path: 'best',
                    name: 'bestForProvince',
                    builder: (_, __) => const BestForProvinceScreen(),
                  ),
                ],
              ),
            ],
          ),

          // 3 — Farms
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/farms',
                name: 'farmsList',
                builder: (_, __) => const FarmsListScreen(),
                routes: [
                  GoRoute(
                    path: 'new',
                    name: 'farmNew',
                    builder: (_, __) => const FarmEditScreen(),
                  ),
                  GoRoute(
                    path: ':id',
                    name: 'farmDetail',
                    builder: (_, state) => FarmDetailScreen(
                      farmId: int.parse(state.pathParameters['id']!),
                      initialTab: state.uri.queryParameters['tab'],
                    ),
                    routes: [
                      GoRoute(
                        path: 'edit',
                        name: 'farmEdit',
                        builder: (_, state) => FarmEditScreen(
                          farmId: int.parse(state.pathParameters['id']!),
                        ),
                      ),
                      GoRoute(
                        path: 'diary/new',
                        name: 'diaryNew',
                        builder: (_, state) => DiaryEntryEditScreen(
                          farmId: int.parse(state.pathParameters['id']!),
                        ),
                      ),
                      GoRoute(
                        path: 'diary/:entryId/edit',
                        name: 'diaryEdit',
                        builder: (_, state) => DiaryEntryEditScreen(
                          farmId: int.parse(state.pathParameters['id']!),
                          entryId: int.parse(state.pathParameters['entryId']!),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),

          // 4 — Knowledge
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/knowledge',
                name: 'knowledgeHub',
                builder: (_, __) => const KnowledgeHubScreen(),
                routes: [
                  GoRoute(
                    path: 'crops',
                    name: 'cropCatalog',
                    builder: (_, __) => const CropCatalogScreen(),
                    routes: [
                      GoRoute(
                        path: ':id',
                        name: 'cropDetail',
                        builder: (_, state) => CropDetailScreen(
                          cropId: int.parse(state.pathParameters['id']!),
                        ),
                      ),
                    ],
                  ),
                  GoRoute(
                    path: 'fertilizer',
                    name: 'fertilizerGuide',
                    builder: (_, __) => const FertilizerGuideScreen(),
                  ),
                  GoRoute(
                    path: 'soil',
                    name: 'soilGuide',
                    builder: (_, __) => const SoilGuideScreen(),
                  ),
                  GoRoute(
                    path: 'rotation',
                    name: 'rotationPrinciples',
                    builder: (_, __) => const RotationPrinciplesScreen(),
                  ),
                  GoRoute(
                    path: 'glossary',
                    name: 'glossary',
                    builder: (_, __) => const GlossaryScreen(),
                  ),
                ],
              ),
            ],
          ),

          // 5 — Insights
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/insights',
                name: 'insights',
                builder: (_, __) => const InsightsScreen(),
                routes: [
                  GoRoute(
                    path: 'province/:id',
                    name: 'provinceProfile',
                    builder: (_, state) => ProvinceProfileScreen(
                      provinceId: int.parse(state.pathParameters['id']!),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    ],
  );
});

/// Logs a `screenViewed` event each time the navigator pushes / replaces a
/// route. Fire-and-forget; errors are swallowed so a logger failure can
/// never break navigation.
class _ScreenViewedObserver extends NavigatorObserver {
  _ScreenViewedObserver(this._ref);
  final Ref _ref;

  void _log(Route<dynamic>? route) {
    final name = route?.settings.name;
    if (name == null || name.isEmpty) return;
    unawaited(
      _ref
          .read(evaluationLoggerProvider)
          .log(EvaluationEventType.screenViewed, payload: {'path': name}),
    );
  }

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) =>
      _log(route);

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) =>
      _log(newRoute);
}

/// Bridges Riverpod providers into a [Listenable] so go_router can
/// re-run its `redirect` whenever any of the gate flags flip. Watches:
///   • onboarding completion — exits the carousel as soon as the flag flips
///   • PIN enabled — toggles whole-app lock on/off when Settings is used
///   • PIN unlocked — bounces back to '/' after a successful unlock
class _AppGateRefreshNotifier extends ChangeNotifier {
  _AppGateRefreshNotifier(this._ref) {
    _subs
      ..add(
        _ref.listen<AsyncValue<bool>>(
          onboardingCompletedProvider,
          (_, __) => notifyListeners(),
          fireImmediately: true,
        ),
      )
      ..add(
        _ref.listen<AsyncValue<bool>>(
          pinEnabledProvider,
          (_, __) => notifyListeners(),
        ),
      )
      ..add(
        _ref.listen<bool>(pinUnlockedProvider, (_, __) => notifyListeners()),
      );
  }

  final Ref _ref;
  final _subs = <ProviderSubscription<Object?>>[];

  @override
  void dispose() {
    for (final s in _subs) {
      s.close();
    }
    super.dispose();
  }
}
