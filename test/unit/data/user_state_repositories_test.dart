// Explicit DateTime args (e.g. DateTime(2026, 1, 1)) are clearer than
// relying on DateTime's silent defaults; suppress the lint for this file.
// ignore_for_file: avoid_redundant_argument_values

import 'package:flutter_test/flutter_test.dart';

import 'package:smart_farming_dss/data/db/user_state_database.dart';
import 'package:smart_farming_dss/data/repositories_impl/drift_diary_repository.dart';
import 'package:smart_farming_dss/data/repositories_impl/drift_farm_repository.dart';
import 'package:smart_farming_dss/domain/entities/climate_zone.dart';
import 'package:smart_farming_dss/domain/entities/diary_entry.dart';
import 'package:smart_farming_dss/domain/entities/farm.dart';

void main() {
  late UserStateDatabase db;

  setUp(() {
    db = UserStateDatabase.inMemory();
  });

  tearDown(() async {
    await db.close();
  });

  group('DriftFarmRepository CRUD', () {
    test('create assigns an id and round-trips fields', () async {
      final repo = DriftFarmRepository(db);
      final created = await repo.create(
        Farm(
          id: 0,
          name: 'West Plot',
          provinceId: 7,
          areaJerib: 4.5,
          soilTypeId: 2,
          climateOverride: ClimateZone.warm,
          notes: 'sandy near the river',
          createdAt: DateTime(2026, 4, 30, 12, 0),
        ),
      );
      expect(created.id, greaterThan(0));

      final fetched = await repo.getById(created.id);
      expect(fetched, isNotNull);
      expect(fetched!.name, 'West Plot');
      expect(fetched.areaJerib, 4.5);
      expect(fetched.climateOverride, ClimateZone.warm);
      expect(fetched.notes, 'sandy near the river');
    });

    test('update modifies persisted fields', () async {
      final repo = DriftFarmRepository(db);
      final created = await repo.create(
        Farm(
          id: 0,
          name: 'Old name',
          provinceId: 1,
          areaJerib: 1,
          soilTypeId: 1,
          createdAt: DateTime(2026, 1, 1),
        ),
      );

      await repo.update(created.copyWith(name: 'New name', areaJerib: 2.5));
      final updated = await repo.getById(created.id);
      expect(updated!.name, 'New name');
      expect(updated.areaJerib, 2.5);
    });

    test('delete removes the row', () async {
      final repo = DriftFarmRepository(db);
      final created = await repo.create(
        Farm(
          id: 0,
          name: 'Temp',
          provinceId: 1,
          areaJerib: 1,
          soilTypeId: 1,
          createdAt: DateTime(2026, 1, 1),
        ),
      );
      await repo.delete(created.id);
      expect(await repo.getById(created.id), isNull);
      expect((await repo.getAll()).length, 0);
    });

    test('getAll returns all created farms', () async {
      final repo = DriftFarmRepository(db);
      for (var i = 0; i < 3; i++) {
        await repo.create(
          Farm(
            id: 0,
            name: 'Farm $i',
            provinceId: 1,
            areaJerib: 1,
            soilTypeId: 1,
            createdAt: DateTime(2026, 1, i + 1),
          ),
        );
      }
      expect((await repo.getAll()).length, 3);
    });
  });

  group('DriftDiaryRepository CRUD', () {
    Future<int> seedFarm() async {
      final farms = DriftFarmRepository(db);
      final f = await farms.create(
        Farm(
          id: 0,
          name: 'Seed Farm',
          provinceId: 1,
          areaJerib: 1,
          soilTypeId: 1,
          createdAt: DateTime(2026, 1, 1),
        ),
      );
      return f.id;
    }

    test('create round-trips a diary entry', () async {
      final farmId = await seedFarm();
      final repo = DriftDiaryRepository(db);
      final created = await repo.create(
        DiaryEntry(
          id: 0,
          farmId: farmId,
          cropId: 1,
          plantedOn: DateTime(2026, 4, 15),
          notes: 'first sowing',
        ),
      );
      expect(created.id, greaterThan(0));
      final fetched = await repo.getById(created.id);
      expect(fetched!.notes, 'first sowing');
      expect(fetched.cropId, 1);
    });

    test('forFarm orders entries newest-first', () async {
      final farmId = await seedFarm();
      final repo = DriftDiaryRepository(db);
      await repo.create(
        DiaryEntry(
          id: 0,
          farmId: farmId,
          cropId: 1,
          plantedOn: DateTime(2026, 1, 1),
        ),
      );
      await repo.create(
        DiaryEntry(
          id: 0,
          farmId: farmId,
          cropId: 2,
          plantedOn: DateTime(2026, 6, 1),
        ),
      );
      final list = await repo.forFarm(farmId);
      expect(list.length, 2);
      expect(list.first.cropId, 2); // newest first
    });

    test('update fills in actual yield after harvest', () async {
      final farmId = await seedFarm();
      final repo = DriftDiaryRepository(db);
      final created = await repo.create(
        DiaryEntry(
          id: 0,
          farmId: farmId,
          cropId: 1,
          plantedOn: DateTime(2026, 4, 15),
        ),
      );
      await repo.update(created.copyWith(actualYieldT: 3.2));
      final updated = await repo.getById(created.id);
      expect(updated!.actualYieldT, 3.2);
    });

    test('delete removes the entry', () async {
      final farmId = await seedFarm();
      final repo = DriftDiaryRepository(db);
      final created = await repo.create(
        DiaryEntry(
          id: 0,
          farmId: farmId,
          cropId: 1,
          plantedOn: DateTime(2026, 4, 15),
        ),
      );
      await repo.delete(created.id);
      expect(await repo.getById(created.id), isNull);
    });
  });
}
