import 'package:flutter/widgets.dart';

import 'package:smart_farming_dss/core/units/unit_formatting.dart';

/// Convenience helpers so any widget can render a number in the active
/// locale's digit script without threading the language code through
/// every call site. Eastern Arabic-Indic digits in fa/ps, Western in en.
extension LocalizedDigits on BuildContext {
  /// Localized integer (no grouping). Returns `'۷'` for `7` under fa-AF.
  String fmtInt(int value) =>
      UnitFormatter.integer(value, Localizations.localeOf(this).languageCode);

  /// Localized number, dropping trailing zeros up to [fractionDigits].
  String fmtNum(num value, {int fractionDigits = 1}) => UnitFormatter.number(
    value,
    Localizations.localeOf(this).languageCode,
    fractionDigits: fractionDigits,
  );
}
