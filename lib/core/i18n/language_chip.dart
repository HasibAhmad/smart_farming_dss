import 'package:flutter/material.dart';

import 'package:smart_farming_dss/app/theme/earthy_colors.dart';

/// Small rounded badge displaying a representative script glyph for a
/// locale. Used inside the language dropdowns so users who can't read
/// the latin language name can still recognise their script.
///
/// Mapping (intentionally short — these are visual cues, not labels):
///   en   → "Aa" on sky tint
///   fa-AF→ "الف" on clay tint
///   ps-AF→ "پ" on field tint
class LanguageChip extends StatelessWidget {
  const LanguageChip({required this.locale, this.size = 28, super.key});

  final Locale locale;
  final double size;

  @override
  Widget build(BuildContext context) {
    final c = context.earthy;
    final (text, bg, fg) = switch (locale.languageCode) {
      'en' => ('Aa', c.skyTint, const Color(0xFF2C4A66)),
      'fa' => ('الف', c.clayTint, c.clayDeep),
      'ps' => ('پ', c.fieldTint, c.fieldDeep),
      _ => ('?', c.paperDeep, c.inkSoft),
    };
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: fg,
          fontSize: 12,
          fontWeight: FontWeight.w700,
          height: 1,
        ),
      ),
    );
  }
}
