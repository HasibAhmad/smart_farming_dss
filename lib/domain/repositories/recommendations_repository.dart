import 'package:smart_farming_dss/domain/dss/recommendation.dart';

/// Persistence of saved [Recommendation] snapshots in
/// `user_state.recommendations`. The payload is stored as JSON so future
/// schema changes don't break old saved plans (CLAUDE.md §3.9).
abstract class RecommendationsRepository {
  /// Insert a new snapshot. Returns the auto-incremented `recommendations.id`
  /// from drift.
  Future<int> save(Recommendation rec, {required String language});

  /// All saved plans, newest first.
  Future<List<Recommendation>> getAll();

  /// Saved plans for one farm, newest first.
  Future<List<Recommendation>> getForFarm(int farmId);

  /// The single most recent saved plan (for the Today screen's "Continue
  /// last plan" block); null when nothing is saved yet.
  Future<Recommendation?> latest();

  Future<void> delete(int rowId);
}
