import 'package:flutter/material.dart';

import 'package:smart_farming_dss/app/theme/earthy_colors.dart';
import 'package:smart_farming_dss/core/date/solar_hijri_adapter.dart';

/// Twelve Solar-Hijri month cells laid out in a 2×6 grid with the
/// active month painted field-green. Decorative — taps are no-ops.
class MonthStrip extends StatelessWidget {
  /// Creates a strip with [currentMonth] (1..12) highlighted.
  const MonthStrip({required this.currentMonth, super.key});

  /// The Solar-Hijri month index (1 = Hamal, 12 = Hut) to highlight.
  final int currentMonth;

  @override
  Widget build(BuildContext context) {
    final c = context.earthy;
    final code = Localizations.localeOf(context).languageCode;
    final names = switch (code) {
      'ps' => solarHijriMonthsPashto,
      'en' => solarHijriMonthsEnglish,
      _ => solarHijriMonthsDari,
    };
    return GridView.count(
      crossAxisCount: 6,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 4,
      crossAxisSpacing: 4,
      childAspectRatio: 1.6,
      children: [
        for (var i = 1; i <= 12; i++)
          Container(
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: i == currentMonth ? c.field : Colors.white,
              border: Border.all(color: c.paperLine),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              names[i],
              style: TextStyle(
                color: i == currentMonth ? Colors.white : c.inkSoft,
                fontSize: 11,
                fontWeight: i == currentMonth
                    ? FontWeight.w700
                    : FontWeight.w500,
              ),
            ),
          ),
      ],
    );
  }
}
