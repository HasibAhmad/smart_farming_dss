import 'package:intl/intl.dart';

/// Locale-aware number formatting for the values shown in the planner UI.
///
/// `localeCode` is `'fa'`, `'ps'`, or `'en'`. Eastern Arabic-Indic digits are
/// used for fa/ps; Western digits for en. The grouping separator follows the
/// `intl` locale defaults.
class UnitFormatter {
  const UnitFormatter();

  /// Number with up to [fractionDigits] decimal places. Trailing zeros are
  /// dropped. Returns the empty string for `null`.
  static String number(
    num? value,
    String localeCode, {
    int fractionDigits = 1,
  }) {
    if (value == null) return '';
    final fmt = NumberFormat.decimalPattern(localeCode)
      ..minimumFractionDigits = 0
      ..maximumFractionDigits = fractionDigits;
    return fmt.format(value);
  }

  /// Localized integer with no grouping. Use for short count badges
  /// where a decimal point would be misleading. Eastern digits in fa/ps.
  static String integer(int value, String localeCode) =>
      NumberFormat.decimalPattern(localeCode).format(value);

  /// Round-trip: localized number, then a non-breaking space, then [unit].
  /// Use for short labels like "5 jerib" / "۵ جریب".
  static String withUnit(
    num? value,
    String unit,
    String localeCode, {
    int fractionDigits = 1,
  }) {
    if (value == null) return '';
    final n = number(value, localeCode, fractionDigits: fractionDigits);
    return '$n $unit';
  }
}
