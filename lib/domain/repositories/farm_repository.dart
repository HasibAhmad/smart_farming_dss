import 'package:smart_farming_dss/domain/entities/farm.dart';

abstract class FarmRepository {
  Future<List<Farm>> getAll();
  Future<Farm?> getById(int id);

  /// Persists a new farm. The implementation assigns the auto-incremented
  /// `id`; the [farm] passed in may have any placeholder id (e.g. 0) and
  /// the returned [Farm] carries the actual id.
  Future<Farm> create(Farm farm);

  Future<void> update(Farm farm);
  Future<void> delete(int id);
}
