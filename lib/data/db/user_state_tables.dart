import 'package:drift/drift.dart';

// Schema mirrors CLAUDE.md §3.9. This DB is created on-device and is the only
// place the app writes (the bundled dss.db is read-only).

@DataClassName('FarmRow')
class Farms extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  IntColumn get provinceId => integer()();
  RealColumn get areaJerib => real()();
  IntColumn get soilTypeId => integer()();
  TextColumn get climateOverride => text().nullable()();
  DateTimeColumn get createdAt => dateTime().clientDefault(DateTime.now)();
  TextColumn get notes => text().nullable()();
}

@DataClassName('CropDiaryEntryRow')
class CropDiaryEntries extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get farmId => integer().references(Farms, #id)();
  IntColumn get cropId => integer()();
  DateTimeColumn get plantedOn => dateTime()();
  DateTimeColumn get expectedHarvestOn => dateTime().nullable()();
  RealColumn get actualYieldT => real().nullable()();
  TextColumn get notes => text().nullable()();
  TextColumn get photoPath => text().nullable()();
}

@DataClassName('RecommendationRow')
class Recommendations extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get farmId => integer().nullable().references(Farms, #id)();
  IntColumn get cropId => integer()();
  DateTimeColumn get generatedAt => dateTime().clientDefault(DateTime.now)();
  TextColumn get language => text()();
  TextColumn get payloadJson => text()();
  IntColumn get planVersion => integer().withDefault(const Constant(1))();
}

@DataClassName('RecommendationPdfRow')
class RecommendationsPdf extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get recommendationId =>
      integer().references(Recommendations, #id)();
  TextColumn get filePath => text()();
}

@DataClassName('NotificationLogRow')
class NotificationsLog extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get farmId => integer().nullable().references(Farms, #id)();
  TextColumn get kind => text()();
  DateTimeColumn get scheduledFor => dateTime()();
  DateTimeColumn get firedAt => dateTime().nullable()();
  DateTimeColumn get dismissedAt => dateTime().nullable()();
}

@DataClassName('EvaluationEventRow')
class EvaluationEvents extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get ts => dateTime().clientDefault(DateTime.now)();
  TextColumn get eventType => text()();
  TextColumn get payloadJson => text()();
}

@DataClassName('AppSettingRow')
class AppSettings extends Table {
  TextColumn get key => text()();
  TextColumn get value => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {key};
}
