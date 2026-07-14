import 'package:flutter/material.dart';

import 'package:smart_farming_dss/app/theme/earthy_colors.dart';

/// Tone palette options for [EarthyChip]. Each tone maps to one of the
/// Earthy palette tints with a darker foreground for legibility.
enum ChipTone {
  /// Field green (success / good rotation / open window).
  field,

  /// Clay (urgent / warning / -2 rotation).
  clay,

  /// Wheat (caution / possible suitability).
  wheat,

  /// Sky blue (informational / urea).
  sky,

  /// Soil brown (organic matter).
  soil,

  /// White-on-paperLine outline for unstyled labels.
  neutral,
}

/// Pill-shaped chip used for numeric score badges (`+2`, `15%`),
/// tier counts, and similar non-uppercase labels. Pairs with the
/// uppercase-only `EarthyTag`; pick whichever matches the label
/// semantics.
class EarthyChip extends StatelessWidget {
  /// Creates an [EarthyChip] with [label] painted in [tone].
  const EarthyChip({
    required this.label,
    this.tone = ChipTone.neutral,
    this.dense = false,
    super.key,
  });

  /// Text shown inside the chip. Rendered as-is (not uppercased).
  final String label;

  /// Color tone — drives both background tint and foreground ink.
  final ChipTone tone;

  /// When true, uses tighter padding and smaller font for inline use
  /// (e.g. inside a list-tile trailing area).
  final bool dense;

  @override
  Widget build(BuildContext context) {
    final c = context.earthy;
    final (bg, fg) = switch (tone) {
      ChipTone.field => (c.fieldTint, c.fieldDeep),
      ChipTone.clay => (c.clayTint, c.clayDeep),
      ChipTone.wheat => (c.wheatTint, const Color(0xFF6B4920)),
      ChipTone.sky => (c.skyTint, const Color(0xFF2C4A66)),
      ChipTone.soil => (c.soilTint, c.soil),
      ChipTone.neutral => (Colors.white, c.inkSoft),
    };
    return Container(
      padding: EdgeInsetsDirectional.fromSTEB(
        dense ? 8 : 10,
        dense ? 3 : 4,
        dense ? 8 : 10,
        dense ? 3 : 4,
      ),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
        border: tone == ChipTone.neutral
            ? Border.all(color: c.paperLine)
            : null,
      ),
      child: Text(
        label,
        style: TextStyle(
          color: fg,
          fontSize: dense ? 10 : 11,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
