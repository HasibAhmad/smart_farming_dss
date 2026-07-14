// ignore_for_file: lines_longer_than_80_chars

import 'package:flutter/material.dart';

import 'package:smart_farming_dss/app/theme/earthy_colors.dart';
import 'package:smart_farming_dss/app/widgets/crop_emblem.dart';
import 'package:smart_farming_dss/core/date/solar_hijri_adapter.dart';
import 'package:smart_farming_dss/domain/entities/crop.dart';
import 'package:smart_farming_dss/features/insights/yearly_sowing_windows_provider.dart';

/// Gantt-style timeline of sowing + harvest windows for a list of crops
/// across the 12 Solar-Hijri months. Renders one row per crop with a
/// field-green sow band and a wheat-orange harvest band over a paper-tone
/// track. A dashed clay vertical "NOW" indicator marks [currentMonth].
///
/// Phase G — used by the Province profile screen.
class YearlySowingWindows extends StatelessWidget {
  /// Creates a Gantt for the given [rows], with [currentMonth] (1..12)
  /// pinning the NOW indicator.
  const YearlySowingWindows({
    required this.rows,
    required this.currentMonth,
    super.key,
  });

  /// One per crop. Order is preserved (caller decides ranking).
  final List<CropCalendarRow> rows;

  /// Solar-Hijri month index (1 = Hamal … 12 = Hut) to highlight in the
  /// header and pin the NOW line to.
  final int currentMonth;

  static const double _gutterWidth = 88;
  static const double _rowHeight = 28;
  static const double _rowGap = 6;

  @override
  Widget build(BuildContext context) {
    final c = context.earthy;
    final code = Localizations.localeOf(context).languageCode;
    final months = switch (code) {
      'ps' => solarHijriMonthsPashto,
      'en' => solarHijriMonthsEnglish,
      _ => solarHijriMonthsDari,
    };
    String shortMonth(int m) {
      final name = months[m];
      if (code == 'en' && name.length > 3) return name.substring(0, 3);
      return name;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header
        Row(
          children: [
            const SizedBox(width: _gutterWidth),
            Expanded(
              child: Row(
                children: [
                  for (var m = 1; m <= 12; m++)
                    Expanded(
                      child: Center(
                        child: Text(
                          shortMonth(m),
                          style: TextStyle(
                            fontSize: 9,
                            fontWeight: m == currentMonth
                                ? FontWeight.w700
                                : FontWeight.w500,
                            color: m == currentMonth ? c.clayDeep : c.inkMute,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        for (final row in rows)
          Padding(
            padding: const EdgeInsetsDirectional.only(bottom: _rowGap),
            child: SizedBox(
              height: _rowHeight,
              child: Row(
                children: [
                  SizedBox(
                    width: _gutterWidth,
                    child: Row(
                      children: [
                        CropEmblem(
                          canonicalEnglish: row.crop.canonicalEnglish,
                          size: 22,
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            _localizedName(row.crop, code),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: _BandTrack(
                      row: row,
                      currentMonth: currentMonth,
                      c: c,
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

class _BandTrack extends StatelessWidget {
  const _BandTrack({
    required this.row,
    required this.currentMonth,
    required this.c,
  });
  final CropCalendarRow row;
  final int currentMonth;
  final EarthyColors c;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (ctx, box) {
        final cellWidth = box.maxWidth / 12;
        return Stack(
          children: [
            // Track
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: c.paperDeep,
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
            ),
            // Sow band
            if (row.window.sowStart != null && row.window.sowEnd != null)
              ..._bandWidgets(
                cellWidth: cellWidth,
                startMonth: row.window.sowStart!.month,
                endMonth: row.window.sowEnd!.month,
                color: c.field,
              ),
            // Harvest band
            if (row.window.harvestStart != null &&
                row.window.harvestEnd != null)
              ..._bandWidgets(
                cellWidth: cellWidth,
                startMonth: row.window.harvestStart!.month,
                endMonth: row.window.harvestEnd!.month,
                color: c.wheat,
              ),
            // Dashed NOW line
            Positioned(
              left: cellWidth * (currentMonth - 1) + cellWidth / 2 - 0.75,
              top: 0,
              bottom: 0,
              child: SizedBox(
                width: 1.5,
                child: CustomPaint(painter: _DashedLine(color: c.clay)),
              ),
            ),
          ],
        );
      },
    );
  }

  /// Returns one or two `Positioned` band widgets so a wrapping window
  /// (e.g. Aqrab→Hamal) is painted as two segments — one ending at month
  /// 12, one starting at month 1.
  List<Widget> _bandWidgets({
    required double cellWidth,
    required int startMonth,
    required int endMonth,
    required Color color,
  }) {
    Widget seg(int s, int e) => Positioned(
      left: cellWidth * (s - 1),
      top: 3,
      bottom: 3,
      width: cellWidth * (e - s + 1),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(4),
        ),
      ),
    );
    if (startMonth <= endMonth) {
      return [seg(startMonth, endMonth)];
    }
    return [seg(startMonth, 12), seg(1, endMonth)];
  }
}

class _DashedLine extends CustomPainter {
  _DashedLine({required this.color});
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.5;
    const dashH = 3.0;
    const gap = 3.0;
    var y = 0.0;
    while (y < size.height) {
      canvas.drawLine(Offset(0, y), Offset(0, y + dashH), paint);
      y += dashH + gap;
    }
  }

  @override
  bool shouldRepaint(_DashedLine old) => old.color != color;
}

String _localizedName(Crop c, String code) {
  switch (code) {
    case 'ps':
      return c.canonicalPashto ?? c.canonicalDari;
    case 'en':
      return c.canonicalEnglish ?? c.canonicalDari;
    default:
      return c.canonicalDari;
  }
}
