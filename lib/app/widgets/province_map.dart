import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:smart_farming_dss/app/theme/earthy_colors.dart';
import 'package:smart_farming_dss/domain/entities/production_stat.dart';
import 'package:smart_farming_dss/domain/entities/province.dart';

/// Hard-coded normalized coordinates (0..320 × 0..140) for the top
/// provinces. The afghanistan_outline.svg uses the same viewBox so dot
/// placement aligns 1:1 by ratio.
const _provinceCoords = <String, ({double x, double y})>{
  'Balkh': (x: 90, y: 60),
  'Herat': (x: 60, y: 90),
  'Kunduz': (x: 160, y: 50),
  'Baghlan': (x: 200, y: 80),
  'Takhar': (x: 240, y: 90),
  'Kabul': (x: 140, y: 100),
  'Kandahar': (x: 110, y: 115),
  'Helmand': (x: 75, y: 110),
  'Nangarhar': (x: 200, y: 105),
  'Faryab': (x: 60, y: 50),
};

/// Stylized country outline overlaid with clay-tinted dots sized by area
/// share. Province lookup is by `Province.nameEnglish` against the
/// hard-coded table above; provinces not in the table are skipped (the
/// design intentionally surfaces the top ~10).
class ProvinceMap extends StatelessWidget {
  /// Creates a province map for [stats] paired with the matching
  /// [provinces] list (used for the English-name lookup).
  const ProvinceMap({required this.stats, required this.provinces, super.key});

  /// Production rows, expected to be pre-sorted desc by area.
  final List<ProductionStat> stats;

  /// Province registry — used to resolve `provinceId` → `nameEnglish`.
  final List<Province> provinces;

  @override
  Widget build(BuildContext context) {
    final c = context.earthy;
    final pById = {for (final p in provinces) p.id: p};
    final maxArea = stats
        .map((s) => s.areaHa ?? 0)
        .fold<double>(0, (a, b) => a > b ? a : b);

    return AspectRatio(
      aspectRatio: 320 / 140,
      child: LayoutBuilder(
        builder: (ctx, box) {
          final dots = <Widget>[];
          for (final stat in stats.take(10)) {
            final province = pById[stat.provinceId];
            if (province == null) continue;
            final coord = _provinceCoords[province.nameEnglish];
            if (coord == null) continue;
            final share = maxArea == 0 ? 0.0 : (stat.areaHa ?? 0) / maxArea;
            final r = 4.0 + share * 10.0;
            final cx = coord.x / 320 * box.maxWidth;
            final cy = coord.y / 140 * box.maxHeight;
            dots.add(
              Positioned(
                left: cx - r,
                top: cy - r,
                width: r * 2,
                height: r * 2,
                child: Container(
                  decoration: BoxDecoration(
                    color: c.clay.withValues(alpha: 0.7),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            );
          }
          return Stack(
            children: [
              Positioned.fill(
                child: SvgPicture.asset(
                  'assets/illustrations/afghanistan_outline.svg',
                ),
              ),
              ...dots,
            ],
          );
        },
      ),
    );
  }
}
