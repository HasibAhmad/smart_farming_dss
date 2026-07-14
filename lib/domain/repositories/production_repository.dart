import 'package:smart_farming_dss/domain/entities/production_stat.dart';

abstract class ProductionRepository {
  /// All (province × crop) entries for one province (excludes national totals).
  Future<List<ProductionStat>> forProvince(int provinceId);

  /// All entries for one crop across provinces (excludes national totals).
  Future<List<ProductionStat>> forCrop(int cropId);

  /// The national-aggregate row for a crop (`isNationalTotal == true`).
  Future<ProductionStat?> nationalTotalForCrop(int cropId);
}
