import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:smart_farming_dss/app/providers.dart';
import 'package:smart_farming_dss/core/date/solar_hijri_adapter.dart';
import 'package:smart_farming_dss/core/date/today_provider.dart';
import 'package:smart_farming_dss/domain/entities/crop.dart';
import 'package:smart_farming_dss/features/today/active_farm_provider.dart';

/// One in-progress planting on the active farm — the latest diary
/// entry whose `actualYieldT` is null (i.e., not yet harvested).
class CurrentlyGrowingEntry {
  const CurrentlyGrowingEntry({required this.crop, required this.daysIn});

  final Crop crop;

  /// Whole days between today and the diary `plantedOn` date,
  /// non-negative. The hero card displays this as "N days in".
  final int daysIn;
}

/// Returns the most recent unharvested planting for the active farm,
/// or `null` if there is no farm, no diary entries, or every entry
/// already has an actual yield logged.
final currentlyGrowingProvider = FutureProvider<CurrentlyGrowingEntry?>((
  ref,
) async {
  final farm = await ref.watch(activeFarmProvider.future);
  if (farm == null) return null;

  final diaryRepo = ref.watch(diaryRepositoryProvider);
  final entries = await diaryRepo.forFarm(farm.id);
  if (entries.isEmpty) return null;

  // Latest unharvested first.
  final unharvested = entries.where((e) => e.actualYieldT == null).toList()
    ..sort((a, b) => b.plantedOn.compareTo(a.plantedOn));
  if (unharvested.isEmpty) return null;
  final latest = unharvested.first;

  final cropRepo = ref.watch(cropRepositoryProvider);
  final crop = await cropRepo.getById(latest.cropId);
  if (crop == null) return null;

  final today = SolarHijriAdapter.toGregorian(ref.watch(todayProvider));
  final days = today.difference(latest.plantedOn).inDays;
  return CurrentlyGrowingEntry(crop: crop, daysIn: days < 0 ? 0 : days);
});
