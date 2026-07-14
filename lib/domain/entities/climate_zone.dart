/// Climate zones used by the DSS to select seasonal sowing-date columns and
/// to default a farm's climate when the user hasn't overridden it.
///
/// Mirrors the CHECK constraint on `provinces.default_climate_zone` in
/// `data_pipeline/ingest/09_build_db.py`.
enum ClimateZone {
  cold('cold'),
  warm('warm'),
  temperate('temperate');

  const ClimateZone(this.dbValue);

  /// String value as stored in the SQLite `provinces.default_climate_zone`
  /// column.
  final String dbValue;

  static ClimateZone fromDb(String value) {
    return ClimateZone.values.firstWhere(
      (z) => z.dbValue == value,
      orElse: () => throw ArgumentError('Unknown climate zone: $value'),
    );
  }
}
