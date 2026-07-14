import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:smart_farming_dss/app/providers.dart';
import 'package:smart_farming_dss/domain/entities/farm.dart';

/// Settings key holding the integer id of the currently selected farm.
const String activeFarmIdSettingsKey = 'active_farm_id';

/// All farms the user has created. Empty list when there are none.
final allFarmsProvider = FutureProvider<List<Farm>>(
  (ref) => ref.watch(farmRepositoryProvider).getAll(),
);

/// The active farm, resolved from `app_settings.active_farm_id` if present,
/// otherwise the first farm in [allFarmsProvider]. `null` when the user has
/// no farms — that is the trigger for the Today screen's empty state.
final activeFarmProvider = FutureProvider<Farm?>((ref) async {
  final farms = await ref.watch(allFarmsProvider.future);
  if (farms.isEmpty) return null;

  final settings = ref.watch(appSettingsRepositoryProvider);
  final selectedId = await settings.getInt(activeFarmIdSettingsKey);
  if (selectedId != null) {
    final match = farms.where((f) => f.id == selectedId).toList();
    if (match.isNotEmpty) return match.first;
  }
  // Fallback: first farm (creation order).
  return farms.first;
});

/// Mutator to switch the active farm. Persists to settings and invalidates
/// downstream providers so the UI refreshes.
class ActiveFarmController {
  ActiveFarmController(this._ref);
  final Ref _ref;

  Future<void> setActive(int farmId) async {
    await _ref
        .read(appSettingsRepositoryProvider)
        .setInt(activeFarmIdSettingsKey, farmId);
    _ref.invalidate(activeFarmProvider);
  }
}

final activeFarmControllerProvider = Provider<ActiveFarmController>(
  ActiveFarmController.new,
);
