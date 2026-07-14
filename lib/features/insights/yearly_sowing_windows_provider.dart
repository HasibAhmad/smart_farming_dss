import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:smart_farming_dss/app/providers.dart';
import 'package:smart_farming_dss/domain/entities/calendar_window.dart';
import 'package:smart_farming_dss/domain/entities/crop.dart';

/// One row of the Province profile's `YearlySowingWindows` Gantt:
/// crop + its full calendar window.
class CropCalendarRow {
  const CropCalendarRow({required this.crop, required this.window});
  final Crop crop;
  final CalendarWindow window;
}

/// Returns up to 6 `(crop, calendarWindow)` records for the given province,
/// ranked by area, only including crops with a complete calendar window.
/// Composes the existing production / crop / calendar repositories — no
/// new aggregations or schema touches.
final provinceCropCalendarsProvider =
    FutureProvider.family<List<CropCalendarRow>, int>((ref, provinceId) async {
      final prodRepo = ref.watch(productionRepositoryProvider);
      final cropRepo = ref.watch(cropRepositoryProvider);
      final calendarRepo = ref.watch(calendarRepositoryProvider);

      final stats = await prodRepo.forProvince(provinceId);
      stats.sort((a, b) => (b.areaHa ?? 0).compareTo(a.areaHa ?? 0));

      final out = <CropCalendarRow>[];
      for (final stat in stats.take(8)) {
        final crop = await cropRepo.getById(stat.cropId);
        final window = await calendarRepo.getForCrop(stat.cropId);
        if (crop == null || window == null || !window.hasCompleteData) {
          continue;
        }
        out.add(CropCalendarRow(crop: crop, window: window));
        if (out.length >= 6) break;
      }
      return out;
    });
