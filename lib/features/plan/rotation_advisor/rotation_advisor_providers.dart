import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:smart_farming_dss/app/providers.dart';
import 'package:smart_farming_dss/domain/dss/rotation_engine.dart';
import 'package:smart_farming_dss/domain/entities/crop.dart';

/// Settings for the Rotation Advisor screen — held outside the FutureProvider
/// so the user can change the previous crop without disposing/recreating
/// every other piece of state.
final rotationAdvisorPreviousCropProvider = StateProvider<int?>((ref) => null);

/// Result of one ranked successor candidate.
class RotationRanking {
  const RotationRanking({
    required this.candidate,
    required this.score,
    required this.reasonKey,
    required this.fromHeuristic,
  });

  final Crop candidate;
  final int score;
  final String reasonKey;
  final bool fromHeuristic;
}

/// Ranks every crop in the catalog as a successor for the chosen previous
/// crop (CLAUDE.md §4.2.2). Empty list while no previous crop is selected.
final rotationRankingsProvider = FutureProvider<List<RotationRanking>>((
  ref,
) async {
  final previousId = ref.watch(rotationAdvisorPreviousCropProvider);
  if (previousId == null) return const [];

  final cropRepo = ref.watch(cropRepositoryProvider);
  final rotationRepo = ref.watch(rotationRepositoryProvider);

  final previous = await cropRepo.getById(previousId);
  if (previous == null) return const [];

  final all = await cropRepo.getAll();
  final candidates = all.where((c) => c.id != previousId).toList();
  final explicit = await rotationRepo.successorsOf(previousId);
  final ruleByCandidate = {for (final r in explicit) r.successorCropId: r};

  final ranked = RotationEngine.rankCandidates(
    previousCrop: previous,
    candidates: candidates,
    ruleLookup: (cid) => ruleByCandidate[cid],
  );

  // Map back to display rows. Engine output is already sorted by score desc
  // then candidateCropId asc.
  final byId = {for (final c in candidates) c.id: c};
  return [
    for (final r in ranked)
      RotationRanking(
        candidate: byId[r.feedback.candidateCropId]!,
        score: r.feedback.score,
        reasonKey: r.feedback.reasonKey,
        fromHeuristic: r.feedback.fromHeuristic,
      ),
  ];
});
