import 'package:flutter/material.dart';

import 'package:smart_farming_dss/app/theme/earthy_colors.dart';

/// Uppercase pill tag used for source labels (`MAIL_AGRO_1403`),
/// step counters (`01 / 03`), tier badges, etc. Background and
/// foreground come from the [variant] selection; the design system
/// matches `styles/tokens.css` `.tag.*` classes.
class EarthyTag extends StatelessWidget {
  const EarthyTag(this.label, {this.variant = TagVariant.field, super.key});

  final String label;
  final TagVariant variant;

  @override
  Widget build(BuildContext context) {
    final c = context.earthy;
    final (bg, fg) = switch (variant) {
      TagVariant.field => (c.fieldTint, c.fieldDeep),
      TagVariant.clay => (c.clayTint, c.clayDeep),
      TagVariant.wheat => (c.wheatTint, const Color(0xFF6B4920)),
      TagVariant.sky => (c.skyTint, const Color(0xFF2C4A66)),
      TagVariant.soil => (c.soilTint, c.soil),
    };
    return Container(
      padding: const EdgeInsetsDirectional.fromSTEB(10, 4, 10, 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label.toUpperCase(),
        style: TextStyle(
          color: fg,
          fontSize: 11,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.04 * 11,
        ),
      ),
    );
  }
}

enum TagVariant { field, clay, wheat, sky, soil }
