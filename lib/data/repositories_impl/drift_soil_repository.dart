import 'package:smart_farming_dss/data/db/dss_database.dart';
import 'package:smart_farming_dss/data/mappers/dss_mappers.dart';
import 'package:smart_farming_dss/domain/entities/soil_type.dart';
import 'package:smart_farming_dss/domain/repositories/soil_repository.dart';

class DriftSoilRepository implements SoilRepository {
  DriftSoilRepository(this._db);
  final DssDatabase _db;

  @override
  Future<List<SoilType>> getAllSimpleTypes() async {
    final rows = await _db.select(_db.soilTypesSimple).get();
    return rows.map((r) => r.toEntity()).toList();
  }

  @override
  Future<SoilType?> getSimpleTypeById(int id) async {
    final row = await (_db.select(
      _db.soilTypesSimple,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
    return row?.toEntity();
  }

  @override
  Future<({double urea, double dap, double organic})> getFertilizerMultipliers(
    int soilSimpleId,
  ) async {
    final row = await (_db.select(
      _db.soilFertilizerAdjustments,
    )..where((t) => t.soilSimpleId.equals(soilSimpleId))).getSingleOrNull();
    if (row == null) {
      return (urea: 1.0, dap: 1.0, organic: 1.0);
    }
    return (
      urea: row.ureaMultiplier,
      dap: row.dapMultiplier,
      organic: row.organicMultiplier,
    );
  }
}
