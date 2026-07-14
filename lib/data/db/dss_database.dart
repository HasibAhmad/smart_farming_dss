import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';

import 'package:smart_farming_dss/data/db/asset_db_loader.dart';
import 'package:smart_farming_dss/data/db/dss_tables.dart';

part 'dss_database.g.dart';

/// Wraps the bundled, read-only reference database (`assets/data/dss.db`).
///
/// The schema is built by `data_pipeline/ingest/09_build_db.py` and shipped
/// pre-populated. Drift never creates or migrates this DB — `onCreate` and
/// `onUpgrade` are intentional no-ops because the file is provisioned by the
/// pipeline and replaced wholesale when a new bundle is shipped (the schema
/// version bumps in the pipeline; old user installs are upgraded by the
/// install delta itself, not by Dart-side migration).
@DriftDatabase(
  tables: [
    SchemaMeta,
    Crops,
    CropAliases,
    Provinces,
    AgronomicGuidelines,
    CropCalendar,
    ProductionArea,
    FertilizerImports,
    SoilTypesSimple,
    SoilFaoClasses,
    SoilSimpleToFao,
    SoilFertilizerAdjustments,
    RotationPrinciples,
    CropRotationCompat,
  ],
)
class DssDatabase extends _$DssDatabase {
  DssDatabase(super.executor);

  /// Open the runtime DB by copying the bundled asset to the documents dir.
  factory DssDatabase.openBundled() {
    const loader = AssetDbLoader(
      assetPath: 'assets/data/dss.db',
      targetFileName: 'dss.db',
    );
    return DssDatabase(
      LazyDatabase(() async {
        final file = await loader.ensureCopiedToDocumentsDir();
        return NativeDatabase.createInBackground(file);
      }),
    );
  }

  /// Open from a specific file path. Used by tests against the in-repo
  /// `assets/data/dss.db` without going through `rootBundle`.
  factory DssDatabase.openFile(File file) => DssDatabase(NativeDatabase(file));

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      // No-op: the bundled DB is pre-populated by the Python pipeline.
    },
    onUpgrade: (m, from, to) async {
      // No-op: bundled-DB upgrades happen via app updates, not Dart code.
    },
  );

  /// Returns the Solar Hijri data year recorded in the bundled DB
  /// (`schema_meta.source_year_solar_hijri`).
  Future<String?> sourceYearSolarHijri() async {
    final row = await (select(
      schemaMeta,
    )..where((t) => t.key.equals('source_year_solar_hijri'))).getSingleOrNull();
    return row?.value;
  }

  /// Returns the schema version baked into the bundled DB
  /// (`schema_meta.schema_version`). Useful for asserting the bundled file
  /// matches what this Dart code expects.
  Future<int?> bundledSchemaVersion() async {
    final row = await (select(
      schemaMeta,
    )..where((t) => t.key.equals('schema_version'))).getSingleOrNull();
    return row == null ? null : int.tryParse(row.value);
  }
}
