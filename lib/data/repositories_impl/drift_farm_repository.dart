import 'package:drift/drift.dart';

import 'package:smart_farming_dss/data/db/user_state_database.dart';
import 'package:smart_farming_dss/data/mappers/user_state_mappers.dart';
import 'package:smart_farming_dss/domain/entities/farm.dart';
import 'package:smart_farming_dss/domain/repositories/farm_repository.dart';

class DriftFarmRepository implements FarmRepository {
  DriftFarmRepository(this._db);
  final UserStateDatabase _db;

  @override
  Future<List<Farm>> getAll() async {
    final rows = await _db.select(_db.farms).get();
    return rows.map((r) => r.toEntity()).toList();
  }

  @override
  Future<Farm?> getById(int id) async {
    final row = await (_db.select(
      _db.farms,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
    return row?.toEntity();
  }

  @override
  Future<Farm> create(Farm farm) async {
    final id = await _db
        .into(_db.farms)
        .insert(
          FarmsCompanion.insert(
            name: farm.name,
            provinceId: farm.provinceId,
            areaJerib: farm.areaJerib,
            soilTypeId: farm.soilTypeId,
            createdAt: Value(farm.createdAt),
            climateOverride: Value(farm.climateOverride?.dbValue),
            notes: Value(farm.notes),
          ),
        );
    return farm.copyWith(id: id);
  }

  @override
  Future<void> update(Farm farm) async {
    await (_db.update(_db.farms)..where((t) => t.id.equals(farm.id))).write(
      FarmsCompanion(
        name: Value(farm.name),
        provinceId: Value(farm.provinceId),
        areaJerib: Value(farm.areaJerib),
        soilTypeId: Value(farm.soilTypeId),
        climateOverride: Value(farm.climateOverride?.dbValue),
        notes: Value(farm.notes),
      ),
    );
  }

  @override
  Future<void> delete(int id) async {
    await (_db.delete(_db.farms)..where((t) => t.id.equals(id))).go();
  }
}
