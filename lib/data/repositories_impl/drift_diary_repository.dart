import 'package:drift/drift.dart';

import 'package:smart_farming_dss/data/db/user_state_database.dart';
import 'package:smart_farming_dss/data/mappers/user_state_mappers.dart';
import 'package:smart_farming_dss/domain/entities/diary_entry.dart';
import 'package:smart_farming_dss/domain/repositories/diary_repository.dart';

class DriftDiaryRepository implements DiaryRepository {
  DriftDiaryRepository(this._db);
  final UserStateDatabase _db;

  @override
  Future<List<DiaryEntry>> forFarm(int farmId) async {
    final rows =
        await (_db.select(_db.cropDiaryEntries)
              ..where((t) => t.farmId.equals(farmId))
              ..orderBy([(t) => OrderingTerm.desc(t.plantedOn)]))
            .get();
    return rows.map((r) => r.toEntity()).toList();
  }

  @override
  Future<DiaryEntry?> getById(int id) async {
    final row = await (_db.select(
      _db.cropDiaryEntries,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
    return row?.toEntity();
  }

  @override
  Future<DiaryEntry> create(DiaryEntry entry) async {
    final id = await _db
        .into(_db.cropDiaryEntries)
        .insert(
          CropDiaryEntriesCompanion.insert(
            farmId: entry.farmId,
            cropId: entry.cropId,
            plantedOn: entry.plantedOn,
            expectedHarvestOn: Value(entry.expectedHarvestOn),
            actualYieldT: Value(entry.actualYieldT),
            notes: Value(entry.notes),
            photoPath: Value(entry.photoPath),
          ),
        );
    return entry.copyWith(id: id);
  }

  @override
  Future<void> update(DiaryEntry entry) async {
    await (_db.update(
      _db.cropDiaryEntries,
    )..where((t) => t.id.equals(entry.id))).write(
      CropDiaryEntriesCompanion(
        farmId: Value(entry.farmId),
        cropId: Value(entry.cropId),
        plantedOn: Value(entry.plantedOn),
        expectedHarvestOn: Value(entry.expectedHarvestOn),
        actualYieldT: Value(entry.actualYieldT),
        notes: Value(entry.notes),
        photoPath: Value(entry.photoPath),
      ),
    );
  }

  @override
  Future<void> delete(int id) async {
    await (_db.delete(
      _db.cropDiaryEntries,
    )..where((t) => t.id.equals(id))).go();
  }
}
