import 'package:drift/drift.dart';

import 'package:smart_farming_dss/data/db/dss_database.dart';
import 'package:smart_farming_dss/data/mappers/dss_mappers.dart';
import 'package:smart_farming_dss/domain/entities/rotation_principle.dart';
import 'package:smart_farming_dss/domain/entities/rotation_rule.dart';
import 'package:smart_farming_dss/domain/repositories/rotation_repository.dart';

class DriftRotationRepository implements RotationRepository {
  DriftRotationRepository(this._db);
  final DssDatabase _db;

  @override
  Future<RotationRule?> rule({
    required int predecessorCropId,
    required int successorCropId,
  }) async {
    final row =
        await (_db.select(_db.cropRotationCompat)..where(
              (t) =>
                  t.predecessorCropId.equals(predecessorCropId) &
                  t.successorCropId.equals(successorCropId),
            ))
            .getSingleOrNull();
    return row?.toEntity();
  }

  @override
  Future<List<RotationRule>> successorsOf(int predecessorCropId) async {
    final rows = await (_db.select(
      _db.cropRotationCompat,
    )..where((t) => t.predecessorCropId.equals(predecessorCropId))).get();
    return rows.map((r) => r.toEntity()).toList();
  }

  @override
  Future<List<RotationPrinciple>> getAllPrinciples() async {
    final rows = await (_db.select(
      _db.rotationPrinciples,
    )..orderBy([(t) => OrderingTerm.asc(t.id)])).get();
    return rows
        .map(
          (r) => RotationPrinciple(
            id: r.id,
            principleKey: r.principleKey,
            descriptionEn: r.descriptionEn,
            score: r.score,
            citationKey: r.citationKey,
          ),
        )
        .toList();
  }
}
