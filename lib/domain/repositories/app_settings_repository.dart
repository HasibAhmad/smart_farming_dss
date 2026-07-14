/// Lightweight key-value access to the user-state `app_settings` table.
///
/// Existing keys (Phase 8 onward):
///   `active_farm_id` — int, the farm currently selected in the Today
///                      screen's farm switcher.
abstract class AppSettingsRepository {
  Future<String?> get(String key);
  Future<void> set(String key, String? value);

  Future<int?> getInt(String key);
  Future<void> setInt(String key, int? value);
}
