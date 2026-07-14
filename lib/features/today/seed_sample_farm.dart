import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:smart_farming_dss/app/providers.dart';
import 'package:smart_farming_dss/domain/entities/farm.dart';
import 'package:smart_farming_dss/features/today/active_farm_provider.dart';
import 'package:smart_farming_dss/features/today/today_providers.dart';

/// Inserts a single demo farm so the Today screen can be exercised
/// end-to-end before Phase 11 ships the real Add-Farm flow. Used by the
/// empty-state CTA in debug builds and by widget tests that need a seeded
/// state.
///
/// Defaults: Kabul (province_id = 1), 5 jerib, soil_type_id = 2 (Loamy).
/// These align with the bundled `dss.db` seed data so downstream queries
/// resolve correctly.
///
/// Accepts [WidgetRef] (UI callers) — provider-side callers can wrap their
/// `Ref` via `ProviderContainer.read(...)` style if ever needed; the empty
/// CTA passes its `WidgetRef` directly.
Future<Farm> seedSampleFarm(
  WidgetRef ref, {
  String name = 'Demo Farm',
  int provinceId = 1,
  double areaJerib = 5,
  int soilTypeId = 2,
}) async {
  final repo = ref.read(farmRepositoryProvider);
  final created = await repo.create(
    Farm(
      id: 0,
      name: name,
      provinceId: provinceId,
      areaJerib: areaJerib,
      soilTypeId: soilTypeId,
      createdAt: DateTime.now(),
    ),
  );
  await ref.read(activeFarmControllerProvider).setActive(created.id);
  ref
    ..invalidate(allFarmsProvider)
    ..invalidate(activeFarmProvider)
    ..invalidate(upcomingEventsProvider);
  return created;
}
