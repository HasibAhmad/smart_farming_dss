import 'package:smart_farming_dss/data/db/user_state_database.dart';
import 'package:smart_farming_dss/domain/entities/climate_zone.dart';
import 'package:smart_farming_dss/domain/entities/diary_entry.dart';
import 'package:smart_farming_dss/domain/entities/farm.dart';

extension FarmMapper on FarmRow {
  Farm toEntity() => Farm(
    id: id,
    name: name,
    provinceId: provinceId,
    areaJerib: areaJerib,
    soilTypeId: soilTypeId,
    climateOverride: climateOverride == null
        ? null
        : ClimateZone.fromDb(climateOverride!),
    createdAt: createdAt,
    notes: notes,
  );
}

extension DiaryEntryMapper on CropDiaryEntryRow {
  DiaryEntry toEntity() => DiaryEntry(
    id: id,
    farmId: farmId,
    cropId: cropId,
    plantedOn: plantedOn,
    expectedHarvestOn: expectedHarvestOn,
    actualYieldT: actualYieldT,
    notes: notes,
    photoPath: photoPath,
  );
}
