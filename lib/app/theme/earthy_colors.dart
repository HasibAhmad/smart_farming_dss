import 'package:flutter/material.dart';

/// Accent colours that don't fit `ColorScheme` but are integral to the
/// Earthy & Warm visual identity (terracotta, wheat, MAIL blue, soil
/// brown, paper hairlines, etc.). Exposed as a `ThemeExtension` so any
/// widget can pull `Theme.of(context).extension<EarthyColors>()`.
@immutable
class EarthyColors extends ThemeExtension<EarthyColors> {
  const EarthyColors({
    required this.paper,
    required this.paperDeep,
    required this.paperLine,
    required this.inkSoft,
    required this.inkMute,
    required this.field,
    required this.fieldDeep,
    required this.fieldSoft,
    required this.fieldTint,
    required this.clay,
    required this.clayDeep,
    required this.clayTint,
    required this.wheat,
    required this.wheatTint,
    required this.sky,
    required this.skyTint,
    required this.soil,
    required this.soilTint,
  });

  final Color paper;
  final Color paperDeep;
  final Color paperLine;
  final Color inkSoft;
  final Color inkMute;
  final Color field;
  final Color fieldDeep;
  final Color fieldSoft;
  final Color fieldTint;
  final Color clay;
  final Color clayDeep;
  final Color clayTint;
  final Color wheat;
  final Color wheatTint;
  final Color sky;
  final Color skyTint;
  final Color soil;
  final Color soilTint;

  /// Light-theme palette — values mirror `styles/tokens.css` `:root`.
  static const light = EarthyColors(
    paper: Color(0xFFF6EFE2),
    paperDeep: Color(0xFFEDE1C9),
    paperLine: Color(0xFFE2D3B3),
    inkSoft: Color(0xFF5A4D35),
    inkMute: Color(0xFF8A7A5B),
    field: Color(0xFF2F5D3A),
    fieldDeep: Color(0xFF1F3F27),
    fieldSoft: Color(0xFF6B8A52),
    fieldTint: Color(0xFFD8E3C8),
    clay: Color(0xFFB65A2E),
    clayDeep: Color(0xFF8A3F1E),
    clayTint: Color(0xFFF1D6C0),
    wheat: Color(0xFFD99A3A),
    wheatTint: Color(0xFFF3DEB3),
    sky: Color(0xFF4A6C8A),
    skyTint: Color(0xFFCFDBE6),
    soil: Color(0xFF6B4226),
    soilTint: Color(0xFFD9C4A8),
  );

  /// Dark-theme palette — mirrors `[data-theme="dark"]` in tokens.css.
  static const dark = EarthyColors(
    paper: Color(0xFF1C1812),
    paperDeep: Color(0xFF251F17),
    paperLine: Color(0xFF3B3225),
    inkSoft: Color(0xFFC8B58D),
    inkMute: Color(0xFF8B7C5E),
    field: Color(0xFF6DA55B),
    fieldDeep: Color(0xFF4A7D3C),
    fieldSoft: Color(0xFF8EB56A),
    fieldTint: Color(0xFF2C3A25),
    clay: Color(0xFFD57A4A),
    clayDeep: Color(0xFFB4592B),
    clayTint: Color(0xFF3A2317),
    wheat: Color(0xFFE8B860),
    wheatTint: Color(0xFF3A2C12),
    sky: Color(0xFF88A9C7),
    skyTint: Color(0xFF1F2C38),
    soil: Color(0xFFB7855E),
    soilTint: Color(0xFF2B1E12),
  );

  @override
  EarthyColors copyWith({
    Color? paper,
    Color? paperDeep,
    Color? paperLine,
    Color? inkSoft,
    Color? inkMute,
    Color? field,
    Color? fieldDeep,
    Color? fieldSoft,
    Color? fieldTint,
    Color? clay,
    Color? clayDeep,
    Color? clayTint,
    Color? wheat,
    Color? wheatTint,
    Color? sky,
    Color? skyTint,
    Color? soil,
    Color? soilTint,
  }) => EarthyColors(
    paper: paper ?? this.paper,
    paperDeep: paperDeep ?? this.paperDeep,
    paperLine: paperLine ?? this.paperLine,
    inkSoft: inkSoft ?? this.inkSoft,
    inkMute: inkMute ?? this.inkMute,
    field: field ?? this.field,
    fieldDeep: fieldDeep ?? this.fieldDeep,
    fieldSoft: fieldSoft ?? this.fieldSoft,
    fieldTint: fieldTint ?? this.fieldTint,
    clay: clay ?? this.clay,
    clayDeep: clayDeep ?? this.clayDeep,
    clayTint: clayTint ?? this.clayTint,
    wheat: wheat ?? this.wheat,
    wheatTint: wheatTint ?? this.wheatTint,
    sky: sky ?? this.sky,
    skyTint: skyTint ?? this.skyTint,
    soil: soil ?? this.soil,
    soilTint: soilTint ?? this.soilTint,
  );

  @override
  EarthyColors lerp(ThemeExtension<EarthyColors>? other, double t) {
    if (other is! EarthyColors) return this;
    return EarthyColors(
      paper: Color.lerp(paper, other.paper, t)!,
      paperDeep: Color.lerp(paperDeep, other.paperDeep, t)!,
      paperLine: Color.lerp(paperLine, other.paperLine, t)!,
      inkSoft: Color.lerp(inkSoft, other.inkSoft, t)!,
      inkMute: Color.lerp(inkMute, other.inkMute, t)!,
      field: Color.lerp(field, other.field, t)!,
      fieldDeep: Color.lerp(fieldDeep, other.fieldDeep, t)!,
      fieldSoft: Color.lerp(fieldSoft, other.fieldSoft, t)!,
      fieldTint: Color.lerp(fieldTint, other.fieldTint, t)!,
      clay: Color.lerp(clay, other.clay, t)!,
      clayDeep: Color.lerp(clayDeep, other.clayDeep, t)!,
      clayTint: Color.lerp(clayTint, other.clayTint, t)!,
      wheat: Color.lerp(wheat, other.wheat, t)!,
      wheatTint: Color.lerp(wheatTint, other.wheatTint, t)!,
      sky: Color.lerp(sky, other.sky, t)!,
      skyTint: Color.lerp(skyTint, other.skyTint, t)!,
      soil: Color.lerp(soil, other.soil, t)!,
      soilTint: Color.lerp(soilTint, other.soilTint, t)!,
    );
  }
}

/// Convenience accessor: `context.earthy.clay`.
extension EarthyColorsContext on BuildContext {
  EarthyColors get earthy =>
      Theme.of(this).extension<EarthyColors>() ?? EarthyColors.light;
}
