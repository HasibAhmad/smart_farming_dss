import 'package:drift/drift.dart';

import 'package:smart_farming_dss/data/db/user_state_database.dart';
import 'package:smart_farming_dss/data/serializers/recommendation_codec.dart';
import 'package:smart_farming_dss/domain/dss/recommendation.dart';
import 'package:smart_farming_dss/domain/repositories/recommendations_repository.dart';

class DriftRecommendationsRepository implements RecommendationsRepository {
  DriftRecommendationsRepository(this._db);
  final UserStateDatabase _db;

  @override
  Future<int> save(Recommendation rec, {required String language}) {
    return _db
        .into(_db.recommendations)
        .insert(
          RecommendationsCompanion.insert(
            farmId: Value(rec.inputs.farmId),
            cropId: rec.inputs.cropId,
            generatedAt: Value(rec.generatedAt),
            language: language,
            payloadJson: RecommendationCodec.encode(rec),
            planVersion: Value(rec.planVersion),
          ),
        );
  }

  @override
  Future<List<Recommendation>> getAll() async {
    final rows = await (_db.select(
      _db.recommendations,
    )..orderBy([(t) => OrderingTerm.desc(t.generatedAt)])).get();
    return rows.map((r) => RecommendationCodec.decode(r.payloadJson)).toList();
  }

  @override
  Future<List<Recommendation>> getForFarm(int farmId) async {
    final rows =
        await (_db.select(_db.recommendations)
              ..where((t) => t.farmId.equals(farmId))
              ..orderBy([(t) => OrderingTerm.desc(t.generatedAt)]))
            .get();
    return rows.map((r) => RecommendationCodec.decode(r.payloadJson)).toList();
  }

  @override
  Future<Recommendation?> latest() async {
    final row =
        await (_db.select(_db.recommendations)
              ..orderBy([(t) => OrderingTerm.desc(t.generatedAt)])
              ..limit(1))
            .getSingleOrNull();
    if (row == null) return null;
    return RecommendationCodec.decode(row.payloadJson);
  }

  @override
  Future<void> delete(int rowId) async {
    await (_db.delete(
      _db.recommendations,
    )..where((t) => t.id.equals(rowId))).go();
  }
}
