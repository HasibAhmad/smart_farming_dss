import 'package:smart_farming_dss/domain/entities/calendar_window.dart';

abstract class CalendarRepository {
  Future<CalendarWindow?> getForCrop(int cropId);

  /// Every crop with a complete sowing window — used by the Today screen's
  /// "What can I plant this week?" block to filter against the current
  /// Solar Hijri date. Crops with `hasCompleteData = 0` are excluded.
  Future<List<CalendarWindow>> getAllWithCompleteData();
}
