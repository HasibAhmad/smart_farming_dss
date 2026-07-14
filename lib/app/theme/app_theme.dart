import 'package:flutter/material.dart';

import 'package:smart_farming_dss/app/theme/earthy_colors.dart';

/// Earthy & Warm visual identity (Phase 17, 2026-05).
///
/// Replaces the prior Material-3-seed theme with an explicit palette
/// rooted in Afghan agriculture: paper background, deep field green,
/// terracotta clay, wheat amber, MAIL blue. Three variants — light,
/// dark, high-contrast — share the same hue family.
///
/// Locale-aware fonts:
/// - English: Inter for UI body, Fraunces for display headings.
/// - Dari/Pashto: Vazirmatn everywhere (per design feedback —
///   "Vazirmatn everywhere including headings").
///
/// Accent colours that don't fit `ColorScheme` are exposed via
/// `EarthyColors` `ThemeExtension`. Pull with
/// `Theme.of(context).extension<EarthyColors>()` or the helper
/// `context.earthy.clay`.
class AppTheme {
  const AppTheme._();

  static const String _arabicFamily = 'Vazirmatn';
  static const String _latinUiFamily = 'Inter';
  static const String _latinDisplayFamily = 'Fraunces';

  static ThemeData light() => _build(EarthyColors.light, Brightness.light);

  static ThemeData dark() => _build(EarthyColors.dark, Brightness.dark);

  /// High-contrast variant — uses the light palette but boosts ink
  /// contrast and elevates outline thickness on inputs.
  static ThemeData highContrast() {
    final base = _build(EarthyColors.light, Brightness.light);
    return base.copyWith(
      colorScheme: base.colorScheme.copyWith(
        onSurface: const Color(0xFF000000),
        outline: const Color(0xFF2A2418),
      ),
    );
  }

  static ThemeData _build(EarthyColors c, Brightness brightness) {
    final ink = brightness == Brightness.light
        ? const Color(0xFF2A2418)
        : const Color(0xFFF3EAD4);

    final scheme = ColorScheme(
      brightness: brightness,
      primary: c.field,
      onPrimary: Colors.white,
      primaryContainer: c.fieldTint,
      onPrimaryContainer: c.fieldDeep,
      secondary: c.clay,
      onSecondary: Colors.white,
      secondaryContainer: c.clayTint,
      onSecondaryContainer: c.clayDeep,
      tertiary: c.wheat,
      onTertiary: const Color(0xFF2A2418),
      tertiaryContainer: c.wheatTint,
      onTertiaryContainer: const Color(0xFF6B4920),
      error: const Color(0xFF9B3A2A),
      onError: Colors.white,
      errorContainer: const Color(0xFFF1D6C0),
      onErrorContainer: const Color(0xFF6B2018),
      surface: c.paper,
      onSurface: ink,
      surfaceContainerLow: c.paper,
      surfaceContainer: c.paperDeep,
      surfaceContainerHigh: c.paperDeep,
      surfaceContainerHighest: c.paperLine,
      onSurfaceVariant: c.inkSoft,
      outline: c.paperLine,
      outlineVariant: c.paperLine,
      shadow: const Color(0x33000000),
      scrim: const Color(0x99000000),
      inverseSurface: ink,
      onInverseSurface: c.paper,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: c.paper,
      extensions: [c],
      appBarTheme: AppBarTheme(
        centerTitle: false,
        backgroundColor: c.paper,
        foregroundColor: ink,
        elevation: 0,
        scrolledUnderElevation: 1,
      ),
      cardTheme: CardThemeData(
        color: brightness == Brightness.light ? Colors.white : c.paperDeep,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          side: BorderSide(color: c.paperLine),
          borderRadius: BorderRadius.circular(22),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: c.field,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(999),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: c.fieldDeep,
          side: BorderSide(color: c.paperLine),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(999),
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(foregroundColor: c.fieldDeep),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: brightness == Brightness.light ? Colors.white : c.paperDeep,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: c.paperLine),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: c.paperLine),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: c.field, width: 1.5),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: c.paperDeep,
        side: BorderSide(color: c.paperLine),
        labelStyle: TextStyle(color: c.inkSoft),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: c.paper,
        indicatorColor: c.fieldTint,
        labelTextStyle: WidgetStatePropertyAll(
          TextStyle(color: c.inkSoft, fontSize: 12),
        ),
      ),
      dividerTheme: DividerThemeData(color: c.paperLine, thickness: 1),
      visualDensity: VisualDensity.standard,
    );
  }

  /// Apply locale-appropriate fonts. English uses Inter for body and
  /// Fraunces for display sizes (`displayLarge`/`Medium`/`Small`,
  /// `headlineLarge`/`Medium`). Dari and Pashto use Vazirmatn for
  /// everything (per design feedback).
  static ThemeData withLocaleFonts(ThemeData base, Locale locale) {
    final family = _bodyFamilyFor(locale);
    final display = _displayFamilyFor(locale);
    final tt = base.textTheme.apply(fontFamily: family);
    final patched = tt.copyWith(
      displayLarge: tt.displayLarge?.copyWith(fontFamily: display),
      displayMedium: tt.displayMedium?.copyWith(fontFamily: display),
      displaySmall: tt.displaySmall?.copyWith(fontFamily: display),
      headlineLarge: tt.headlineLarge?.copyWith(fontFamily: display),
      headlineMedium: tt.headlineMedium?.copyWith(fontFamily: display),
    );
    return base.copyWith(
      textTheme: patched,
      primaryTextTheme: base.primaryTextTheme.apply(fontFamily: family),
    );
  }

  static String _bodyFamilyFor(Locale locale) {
    switch (locale.languageCode) {
      case 'fa':
      case 'ps':
        return _arabicFamily;
      case 'en':
      default:
        return _latinUiFamily;
    }
  }

  /// Display family (used for headlines + display sizes). For
  /// Dari/Pashto this returns Vazirmatn so headings stay in the same
  /// face as body — explicit user request from the design chat.
  static String _displayFamilyFor(Locale locale) {
    switch (locale.languageCode) {
      case 'fa':
      case 'ps':
        return _arabicFamily;
      case 'en':
      default:
        return _latinDisplayFamily;
    }
  }
}
