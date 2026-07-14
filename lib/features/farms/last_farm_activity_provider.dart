import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:smart_farming_dss/app/providers.dart';
import 'package:smart_farming_dss/domain/entities/diary_entry.dart';

/// Newest diary entry for the given farm, or null when no diary entries
/// exist yet. Used by the Farms list to render the "Last activity" line.
///
/// `DiaryRepository.forFarm` already returns rows ordered by `plantedOn`
/// descending, so the first row is the newest activity.
final lastFarmActivityProvider = FutureProvider.family<DiaryEntry?, int>((
  ref,
  farmId,
) async {
  final entries = await ref.watch(diaryRepositoryProvider).forFarm(farmId);
  if (entries.isEmpty) return null;
  return entries.first;
});
