import 'package:drift/drift.dart';

import 'package:smart_farming_dss/data/db/dss_database.dart';
import 'package:smart_farming_dss/data/mappers/dss_mappers.dart';
import 'package:smart_farming_dss/domain/entities/production_stat.dart';
import 'package:smart_farming_dss/domain/repositories/production_repository.dart';

class DriftProductionRepository implements ProductionRepository {
  DriftProductionRepository(this._db);
  final DssDatabase _db;

  @override
  Future<List<ProductionStat>> forProvince(int provinceId) async {
    final rows =
        await (_db.select(_db.productionArea)..where(
              (t) =>
                  t.provinceId.equals(provinceId) & t.isNationalTotal.equals(0),
            ))
            .get();
    return rows.map((r) => r.toEntity()).toList();
  }

  @override
  Future<List<ProductionStat>> forCrop(int cropId) async {
    final rows =
        await (_db.select(_db.productionArea)..where(
              (t) => t.cropId.equals(cropId) & t.isNationalTotal.equals(0),
            ))
            .get();
    return rows.map((r) => r.toEntity()).toList();
  }

  @override
  Future<ProductionStat?> nationalTotalForCrop(int cropId) async {
    final row =
        await (_db.select(_db.productionArea)
              ..where(
                (t) => t.cropId.equals(cropId) & t.isNationalTotal.equals(1),
              )
              ..limit(1))
            .getSingleOrNull();
    return row?.toEntity();
  }
}
