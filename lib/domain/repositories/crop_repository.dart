import 'package:smart_farming_dss/domain/entities/crop.dart';

/// Read-only access to the master crop registry.
abstract class CropRepository {
  Future<List<Crop>> getAll();
  Future<Crop?> getById(int cropId);

  /// Resolve a raw Dari name (possibly an alias) to its canonical [Crop].
  /// Returns null if the name maps to nothing.
  Future<Crop?> resolveByDariName(String name);
}
