/// Area unit conversions used across the planner.
///
/// **Afghan jerib convention**: this app uses **1 jerib = 0.2 hectare**
/// (2 000 m²) — the convention the Ministry of Agriculture, Irrigation and
/// Livestock (MAIL) uses in the agronomic and production datasets that back
/// the DSS engines. Other regional jerib values exist (Iran's jerib is
/// 0.1 ha, an older Afghan jerib was sometimes 0.25 ha) — those are NOT
/// supported here. Documented in `docs/data-model.md`.
class AreaUnits {
  const AreaUnits._();

  /// 1 jerib in hectares — MAIL convention.
  static const double hectarePerJerib = 0.2;

  /// 1 hectare in jeribs.
  static const double jeribPerHectare = 1 / hectarePerJerib; // 5.0

  /// Convert jeribs to hectares (jerib × 0.2).
  static double jeribToHectare(double jerib) => jerib * hectarePerJerib;

  /// Convert hectares to jeribs (hectare ÷ 0.2 = × 5).
  static double hectareToJerib(double hectare) => hectare * jeribPerHectare;
}
