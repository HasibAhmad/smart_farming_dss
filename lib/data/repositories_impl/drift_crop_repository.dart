import 'package:smart_farming_dss/data/db/dss_database.dart';
import 'package:smart_farming_dss/data/mappers/dss_mappers.dart';
import 'package:smart_farming_dss/domain/entities/crop.dart';
import 'package:smart_farming_dss/domain/repositories/crop_repository.dart';

class DriftCropRepository implements CropRepository {
  DriftCropRepository(this._db);
  final DssDatabase _db;

  @override
  Future<List<Crop>> getAll() async {
    final rows = await _db.select(_db.crops).get();
    return rows.map((r) => r.toEntity()).toList();
  }

  @override
  Future<Crop?> getById(int cropId) async {
    final row = await (_db.select(
      _db.crops,
    )..where((t) => t.cropId.equals(cropId))).getSingleOrNull();
    return row?.toEntity();
  }

  @override
  Future<Crop?> resolveByDariName(String name) async {
    // Try canonical first; fall back to alias lookup.
    final canonical = await (_db.select(
      _db.crops,
    )..where((t) => t.canonicalDari.equals(name))).getSingleOrNull();
    if (canonical != null) return canonical.toEntity();

    final alias = await (_db.select(
      _db.cropAliases,
    )..where((t) => t.aliasDari.equals(name))).getSingleOrNull();
    if (alias == null) return null;
    return getById(alias.cropId);
  }
}
