import 'package:smart_farming_dss/data/db/dss_database.dart';
import 'package:smart_farming_dss/domain/entities/agronomic_guideline.dart';
import 'package:smart_farming_dss/domain/entities/calendar_window.dart';
import 'package:smart_farming_dss/domain/entities/climate_zone.dart';
import 'package:smart_farming_dss/domain/entities/crop.dart';
import 'package:smart_farming_dss/domain/entities/production_stat.dart';
import 'package:smart_farming_dss/domain/entities/province.dart';
import 'package:smart_farming_dss/domain/entities/rotation_rule.dart';
import 'package:smart_farming_dss/domain/entities/soil_type.dart';

extension CropMapper on CropRow {
  Crop toEntity() => Crop(
    id: cropId,
    canonicalDari: canonicalDari,
    canonicalPashto: canonicalPashto,
    canonicalEnglish: canonicalEnglish,
    scientificName: scientificName,
    cropFamily: cropFamily,
    cropCategory: cropCategory,
    iconAsset: iconAsset,
    verifiedByExpert: verifiedByExpert == 1,
    notes: notes,
  );
}

extension ProvinceMapper on ProvinceRow {
  Province toEntity() => Province(
    id: provinceId,
    nameDari: nameDari,
    namePashto: namePashto,
    nameEnglish: nameEnglish,
    defaultClimateZone: ClimateZone.fromDb(defaultClimateZone),
    faoNaezZone: faoNaezZone,
    soilAtlasZone: soilAtlasZone,
    elevationBand: elevationBand,
    citationKey: citationKey,
    requiresExpertReview: requiresExpertReview == 1,
  );
}

extension SoilTypeSimpleMapper on SoilTypeSimpleRow {
  SoilType toEntity() => SoilType(
    id: id,
    nameDari: nameDari,
    namePashto: namePashto,
    nameEnglish: nameEnglish,
    description: description,
    identificationHint: identificationHint,
    faoClassDefault: faoClassDefault,
  );
}

extension AgronomicGuidelineMapper on AgronomicGuidelineRow {
  AgronomicGuideline toEntity() => AgronomicGuideline(
    id: id,
    cropId: cropId,
    sowDateColdRaw: sowDateColdRaw,
    sowDateWarmRaw: sowDateWarmRaw,
    seedDrillKgMin: seedDrillKgMin,
    seedDrillKgMax: seedDrillKgMax,
    seedBroadcastKgMin: seedBroadcastKgMin,
    seedBroadcastKgMax: seedBroadcastKgMax,
    ureaKgPerJerib: ureaKgPerJerib,
    dapKgPerJerib: dapKgPerJerib,
    organicTonsPerJerib: organicTonsPerJerib,
    remarks: remarks,
    citationKey: citationKey,
  );
}

extension CalendarWindowMapper on CropCalendarRow {
  CalendarWindow toEntity() {
    CalendarPoint? point(int? week, int? month) {
      if (week == null || month == null) return null;
      return CalendarPoint(week: week, month: month);
    }

    return CalendarWindow(
      id: id,
      cropId: cropId,
      sowStart: point(sowStartWeek, sowStartMonth),
      sowEnd: point(sowEndWeek, sowEndMonth),
      harvestStart: point(harvestStartWeek, harvestStartMonth),
      harvestEnd: point(harvestEndWeek, harvestEndMonth),
      hasCompleteData: hasCompleteData == 1,
      citationKey: citationKey,
    );
  }
}

extension ProductionStatMapper on ProductionAreaRow {
  ProductionStat toEntity() => ProductionStat(
    id: id,
    provinceId: provinceId,
    isNationalTotal: isNationalTotal == 1,
    cropId: cropId,
    areaHa: areaHa,
    yieldTPerHa: yieldTPerHa,
    productionT: productionT,
    citationKey: citationKey,
  );
}

extension RotationRuleMapper on CropRotationCompatRow {
  RotationRule toEntity() => RotationRule(
    predecessorCropId: predecessorCropId,
    successorCropId: successorCropId,
    score: score,
    reasonKey: reasonKey,
    citationKey: citationKey,
    requiresExpertReview: requiresExpertReview == 1,
  );
}
