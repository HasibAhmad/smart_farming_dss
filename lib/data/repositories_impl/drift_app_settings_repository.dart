import 'package:drift/drift.dart';

import 'package:smart_farming_dss/data/db/user_state_database.dart';
import 'package:smart_farming_dss/domain/repositories/app_settings_repository.dart';

class DriftAppSettingsRepository implements AppSettingsRepository {
  DriftAppSettingsRepository(this._db);
  final UserStateDatabase _db;

  @override
  Future<String?> get(String key) async {
    final row = await (_db.select(
      _db.appSettings,
    )..where((t) => t.key.equals(key))).getSingleOrNull();
    return row?.value;
  }

  @override
  Future<void> set(String key, String? value) async {
    await _db
        .into(_db.appSettings)
        .insert(
          AppSettingsCompanion.insert(key: key, value: Value(value)),
          mode: InsertMode.insertOrReplace,
        );
  }

  @override
  Future<int?> getInt(String key) async {
    final raw = await get(key);
    return raw == null ? null : int.tryParse(raw);
  }

  @override
  Future<void> setInt(String key, int? value) async {
    await set(key, value?.toString());
  }
}
