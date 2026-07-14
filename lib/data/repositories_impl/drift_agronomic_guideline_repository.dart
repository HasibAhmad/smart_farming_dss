import 'package:smart_farming_dss/data/db/dss_database.dart';
import 'package:smart_farming_dss/data/mappers/dss_mappers.dart';
import 'package:smart_farming_dss/domain/entities/agronomic_guideline.dart';
import 'package:smart_farming_dss/domain/repositories/agronomic_guideline_repository.dart';

class DriftAgronomicGuidelineRepository
    implements AgronomicGuidelineRepository {
  DriftAgronomicGuidelineRepository(this._db);
  final DssDatabase _db;

  @override
  Future<AgronomicGuideline?> getForCrop(int cropId) async {
    final row =
        await (_db.select(_db.agronomicGuidelines)
              ..where((t) => t.cropId.equals(cropId))
              ..limit(1))
            .getSingleOrNull();
    return row?.toEntity();
  }
}
