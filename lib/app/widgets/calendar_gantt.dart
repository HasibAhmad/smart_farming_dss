import 'package:flutter/material.dart';

import 'package:smart_farming_dss/app/theme/earthy_colors.dart';
import 'package:smart_farming_dss/domain/entities/calendar_window.dart';

/// Twelve Solar-Hijri month-cells painted in field-green for the sow
/// window, wheat-orange for the harvest window, and `paperLine` for idle
/// months. Wraps across the year-boundary when [CalendarWindow.sowStart]
/// month > [CalendarWindow.sowEnd] month (e.g. Aqrab → Hamal).
class CalendarGantt extends StatelessWidget {
  /// Creates a Gantt strip for the given crop calendar window.
  const CalendarGantt({required this.window, super.key});

  /// The crop's calendar window. Missing fields render as all-idle.
  final CalendarWindow window;

  @override
  Widget build(BuildContext context) {
    final c = context.earthy;
    return Row(
      children: [
        for (var m = 1; m <= 12; m++)
          Expanded(
            child: Container(
              margin: const EdgeInsetsDirectional.symmetric(horizontal: 1),
              height: 30,
              decoration: BoxDecoration(
                color: _colorFor(m, c),
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
      ],
    );
  }

  Color _colorFor(int month, EarthyColors c) {
    if (_inWindow(month, window.sowStart?.month, window.sowEnd?.month)) {
      return c.field;
    }
    if (_inWindow(
      month,
      window.harvestStart?.month,
      window.harvestEnd?.month,
    )) {
      return c.wheat;
    }
    return c.paperLine;
  }

  bool _inWindow(int month, int? start, int? end) {
    if (start == null || end == null) return false;
    if (start <= end) return month >= start && month <= end;
    // Wraps across year-end.
    return month >= start || month <= end;
  }
}
