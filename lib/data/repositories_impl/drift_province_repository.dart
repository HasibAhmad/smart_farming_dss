import 'package:smart_farming_dss/data/db/dss_database.dart';
import 'package:smart_farming_dss/data/mappers/dss_mappers.dart';
import 'package:smart_farming_dss/domain/entities/province.dart';
import 'package:smart_farming_dss/domain/repositories/province_repository.dart';

class DriftProvinceRepository implements ProvinceRepository {
  DriftProvinceRepository(this._db);
  final DssDatabase _db;

  @override
  Future<List<Province>> getAll() async {
    final rows = await _db.select(_db.provinces).get();
    return rows.map((r) => r.toEntity()).toList();
  }

  @override
  Future<Province?> getById(int provinceId) async {
    final row = await (_db.select(
      _db.provinces,
    )..where((t) => t.provinceId.equals(provinceId))).getSingleOrNull();
    return row?.toEntity();
  }
}
