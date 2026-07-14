import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:smart_farming_dss/app/providers.dart';
import 'package:smart_farming_dss/domain/dss/recommendation.dart';
import 'package:smart_farming_dss/domain/entities/diary_entry.dart';
import 'package:smart_farming_dss/domain/entities/farm.dart';
import 'package:smart_farming_dss/features/today/active_farm_provider.dart';

/// Single farm by id. Used by the detail screen.
final farmByIdProvider = FutureProvider.family<Farm?, int>(
  (ref, id) => ref.watch(farmRepositoryProvider).getById(id),
);

/// Diary entries for a farm, newest first.
final diaryForFarmProvider = FutureProvider.family<List<DiaryEntry>, int>((
  ref,
  farmId,
) async {
  return ref.watch(diaryRepositoryProvider).forFarm(farmId);
});

/// Saved recommendation snapshots for a farm.
final plansForFarmProvider = FutureProvider.family<List<Recommendation>, int>((
  ref,
  farmId,
) {
  return ref.watch(recommendationsRepositoryProvider).getForFarm(farmId);
});

/// Convenience: invalidate everything that depends on a farm's data after a
/// CRUD mutation. Diary or plan changes call this so the open detail tabs
/// refresh and so the Today screen's active-farm computations refresh too.
///
/// Also kicks off a notification-queue replan in the background so newly
/// added crops / farms gain reminders, and removed ones lose theirs. The
/// replan is fire-and-forget — the UI must not block on it.
void invalidateFarm(WidgetRef ref, int farmId) {
  ref
    ..invalidate(allFarmsProvider)
    ..invalidate(activeFarmProvider)
    ..invalidate(farmByIdProvider(farmId))
    ..invalidate(diaryForFarmProvider(farmId))
    ..invalidate(plansForFarmProvider(farmId));
  // Fire-and-forget: any error here must never crash a CRUD flow.
  Future<void>(() async {
    try {
      await ref.read(notificationOrchestratorProvider).replan();
    } on Object {
      // Notifications are a best-effort enhancement.
    }
  });
}
