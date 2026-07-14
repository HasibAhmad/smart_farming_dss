import 'package:smart_farming_dss/data/db/dss_database.dart';
import 'package:smart_farming_dss/data/mappers/dss_mappers.dart';
import 'package:smart_farming_dss/domain/entities/calendar_window.dart';
import 'package:smart_farming_dss/domain/repositories/calendar_repository.dart';

class DriftCalendarRepository implements CalendarRepository {
  DriftCalendarRepository(this._db);
  final DssDatabase _db;

  @override
  Future<CalendarWindow?> getForCrop(int cropId) async {
    final row =
        await (_db.select(_db.cropCalendar)
              ..where((t) => t.cropId.equals(cropId))
              ..limit(1))
            .getSingleOrNull();
    return row?.toEntity();
  }

  @override
  Future<List<CalendarWindow>> getAllWithCompleteData() async {
    final rows = await (_db.select(
      _db.cropCalendar,
    )..where((t) => t.hasCompleteData.equals(1))).get();
    return rows.map((r) => r.toEntity()).toList();
  }
}
