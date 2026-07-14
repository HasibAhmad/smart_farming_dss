import 'package:smart_farming_dss/domain/entities/soil_type.dart';

abstract class SoilRepository {
  Future<List<SoilType>> getAllSimpleTypes();
  Future<SoilType?> getSimpleTypeById(int id);

  /// Per-soil multipliers used by the fertilizer engine. Returns
  /// `(urea, dap, organic)` multipliers; defaults to `(1, 1, 1)` when no
  /// adjustment row exists.
  Future<({double urea, double dap, double organic})> getFertilizerMultipliers(
    int soilSimpleId,
  );
}
