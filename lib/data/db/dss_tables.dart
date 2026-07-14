import 'package:drift/drift.dart';

// Schema mirrors data_pipeline/ingest/09_build_db.py (SCHEMA_SQL).
// The bundled dss.db is built by the Python pipeline and shipped read-only;
// these Dart definitions exist for type-safe query results, not for creation.

@DataClassName('SchemaMetaRow')
class SchemaMeta extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();

  @override
  Set<Column<Object>> get primaryKey => {key};
}

@DataClassName('CropRow')
class Crops extends Table {
  IntColumn get cropId => integer()();
  TextColumn get canonicalDari => text().unique()();
  TextColumn get canonicalPashto => text().nullable()();
  TextColumn get canonicalEnglish => text().nullable()();
  TextColumn get scientificName => text().nullable()();
  TextColumn get cropFamily => text().nullable()();
  TextColumn get cropCategory => text().nullable()();
  TextColumn get iconAsset => text().nullable()();
  IntColumn get verifiedByExpert => integer().withDefault(const Constant(0))();
  TextColumn get notes => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {cropId};
}

@DataClassName('CropAliasRow')
class CropAliases extends Table {
  TextColumn get aliasDari => text()();
  TextColumn get canonicalDari => text()();
  IntColumn get cropId => integer().references(Crops, #cropId)();
  TextColumn get source => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {aliasDari};
}

@DataClassName('ProvinceRow')
class Provinces extends Table {
  IntColumn get provinceId => integer()();
  TextColumn get nameDari => text()();
  TextColumn get namePashto => text().nullable()();
  TextColumn get nameEnglish => text().nullable()();
  TextColumn get defaultClimateZone => text()
      .withLength(min: 1)
      .customConstraint(
        "NOT NULL CHECK (default_climate_zone IN ('cold','warm','temperate'))",
      )();
  TextColumn get faoNaezZone => text().nullable()();
  TextColumn get soilAtlasZone => text().nullable()();
  TextColumn get elevationBand => text().nullable()();
  TextColumn get citationKey => text().nullable()();
  IntColumn get requiresExpertReview =>
      integer().withDefault(const Constant(1))();

  @override
  Set<Column<Object>> get primaryKey => {provinceId};
}

@DataClassName('AgronomicGuidelineRow')
class AgronomicGuidelines extends Table {
  IntColumn get id => integer()();
  IntColumn get cropId => integer().references(Crops, #cropId)();
  TextColumn get sowDateColdRaw => text().nullable()();
  TextColumn get sowDateWarmRaw => text().nullable()();
  RealColumn get seedDrillKgMin => real().nullable()();
  RealColumn get seedDrillKgMax => real().nullable()();
  RealColumn get seedBroadcastKgMin => real().nullable()();
  RealColumn get seedBroadcastKgMax => real().nullable()();
  RealColumn get ureaKgPerJerib => real().nullable()();
  RealColumn get dapKgPerJerib => real().nullable()();
  RealColumn get organicTonsPerJerib => real().nullable()();
  TextColumn get remarks => text().nullable()();
  TextColumn get citationKey =>
      text().withDefault(const Constant('mail_agronomic_1403'))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DataClassName('CropCalendarRow')
class CropCalendar extends Table {
  IntColumn get id => integer()();
  IntColumn get cropId => integer().references(Crops, #cropId)();
  IntColumn get sowStartWeek => integer().nullable()();
  IntColumn get sowStartMonth => integer().nullable()();
  IntColumn get sowEndWeek => integer().nullable()();
  IntColumn get sowEndMonth => integer().nullable()();
  IntColumn get harvestStartWeek => integer().nullable()();
  IntColumn get harvestStartMonth => integer().nullable()();
  IntColumn get harvestEndWeek => integer().nullable()();
  IntColumn get harvestEndMonth => integer().nullable()();
  IntColumn get hasCompleteData => integer().withDefault(const Constant(0))();
  TextColumn get citationKey =>
      text().withDefault(const Constant('mail_calendar_1403'))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DataClassName('ProductionAreaRow')
class ProductionArea extends Table {
  IntColumn get id => integer()();
  IntColumn get provinceId =>
      integer().nullable().references(Provinces, #provinceId)();
  IntColumn get isNationalTotal => integer().withDefault(const Constant(0))();
  IntColumn get cropId => integer().references(Crops, #cropId)();
  RealColumn get areaHa => real().nullable()();
  RealColumn get yieldTPerHa => real().nullable()();
  RealColumn get productionT => real().nullable()();
  TextColumn get citationKey =>
      text().withDefault(const Constant('mail_production_1403'))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DataClassName('FertilizerImportRow')
class FertilizerImports extends Table {
  IntColumn get id => integer()();
  TextColumn get fertilizerNameDari => text()();
  TextColumn get unit => text().nullable()();
  RealColumn get quantityKg => real().nullable()();
  RealColumn get valueUsd => real().nullable()();
  IntColumn get yearSolarHijri => integer()();
  TextColumn get citationKey =>
      text().withDefault(const Constant('mail_imports_1403'))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DataClassName('SoilTypeSimpleRow')
class SoilTypesSimple extends Table {
  IntColumn get id => integer()();
  TextColumn get nameDari => text()();
  TextColumn get namePashto => text().nullable()();
  TextColumn get nameEnglish => text().nullable()();
  TextColumn get description => text().nullable()();
  TextColumn get identificationHint => text().nullable()();
  TextColumn get faoClassDefault => text().nullable()();
  TextColumn get citationKey =>
      text().withDefault(const Constant('fao_2020_soil_atlas'))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DataClassName('SoilFaoClassRow')
class SoilFaoClasses extends Table {
  IntColumn get id => integer()();
  TextColumn get faoClassCode => text().unique()();
  TextColumn get faoClassName => text()();
  TextColumn get description => text().nullable()();
  TextColumn get citationKey =>
      text().withDefault(const Constant('fao_2020_soil_atlas'))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DataClassName('SoilSimpleToFaoRow')
class SoilSimpleToFao extends Table {
  IntColumn get soilSimpleId => integer().references(SoilTypesSimple, #id)();
  IntColumn get faoClassId => integer().references(SoilFaoClasses, #id)();
  TextColumn get prevalenceNote => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {soilSimpleId, faoClassId};
}

@DataClassName('SoilFertilizerAdjustmentRow')
class SoilFertilizerAdjustments extends Table {
  IntColumn get soilSimpleId => integer().references(SoilTypesSimple, #id)();
  RealColumn get ureaMultiplier => real().withDefault(const Constant(1))();
  RealColumn get dapMultiplier => real().withDefault(const Constant(1))();
  RealColumn get organicMultiplier => real().withDefault(const Constant(1))();
  TextColumn get rationaleKey => text().nullable()();
  TextColumn get citationKey => text().nullable()();
  IntColumn get requiresExpertReview =>
      integer().withDefault(const Constant(1))();

  @override
  Set<Column<Object>> get primaryKey => {soilSimpleId};
}

@DataClassName('RotationPrincipleRow')
class RotationPrinciples extends Table {
  IntColumn get id => integer()();
  TextColumn get principleKey => text().unique()();
  TextColumn get descriptionEn => text()();
  IntColumn get score => integer()();
  TextColumn get citationKey => text()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DataClassName('CropRotationCompatRow')
class CropRotationCompat extends Table {
  IntColumn get predecessorCropId => integer().references(Crops, #cropId)();
  IntColumn get successorCropId => integer().references(Crops, #cropId)();
  IntColumn get score =>
      integer().customConstraint('NOT NULL CHECK (score BETWEEN -2 AND 2)')();
  TextColumn get reasonKey => text()();
  TextColumn get citationKey => text()();
  IntColumn get requiresExpertReview =>
      integer().withDefault(const Constant(1))();

  @override
  Set<Column<Object>> get primaryKey => {predecessorCropId, successorCropId};
}
