import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import 'package:smart_farming_dss/data/db/dss_database.dart';

/// Opens the bundled `assets/data/dss.db` directly from the workspace and
/// verifies that the row counts match what the Python pipeline produced. This
/// is the smoke test that catches schema-drift between the Python ingest and
/// the Drift Dart definitions.
void main() {
  late File dbFile;
  late DssDatabase db;

  setUpAll(() {
    final source = File('assets/data/dss.db');
    if (!source.existsSync()) {
      fail(
        'Bundled dss.db missing at ${source.path}. '
        'Run scripts/run_pipeline.sh to regenerate.',
      );
    }
    // Copy to a temp file so Drift's metadata writes don't dirty the
    // canonical pipeline-produced DB tracked by git.
    final tempDir = Directory.systemTemp.createTempSync('dss_db_test_');
    dbFile = File('${tempDir.path}/dss.db')
      ..writeAsBytesSync(source.readAsBytesSync());
    db = DssDatabase.openFile(dbFile);
  });

  tearDownAll(() async {
    await db.close();
    try {
      dbFile.parent.deleteSync(recursive: true);
    } on FileSystemException {
      // Best-effort cleanup; some Windows file locks linger past close().
    }
  });

  test('schema_meta records pipeline schema version 1', () async {
    expect(await db.bundledSchemaVersion(), 1);
    expect(await db.sourceYearSolarHijri(), '1403');
  });

  test('crops table holds the expected canonical crops', () async {
    final all = await db.select(db.crops).get();
    expect(
      all.length,
      74,
      reason: 'pipeline stage 05 produces 74 canonical crops',
    );
    final wheat = all.firstWhere((c) => c.canonicalEnglish == 'Wheat');
    expect(wheat.scientificName, 'Triticum aestivum');
  });

  test('provinces covers all 34 Afghan provinces', () async {
    final all = await db.select(db.provinces).get();
    expect(all.length, 34);
    final climates = all.map((p) => p.defaultClimateZone).toSet();
    expect(climates, containsAll(<String>{'cold', 'warm', 'temperate'}));
  });

  test('production_area has 1,368 province×crop entries', () async {
    final n = await db
        .customSelect('SELECT COUNT(*) AS n FROM production_area')
        .getSingle();
    expect(n.read<int>('n'), 1368);
  });

  test(
    'crop_rotation_compat has 955 pairwise entries, scores in [-2, +2]',
    () async {
      final rows = await db.select(db.cropRotationCompat).get();
      expect(rows.length, 955);
      for (final r in rows) {
        expect(r.score, inInclusiveRange(-2, 2));
      }
    },
  );

  test(
    'agronomic_guidelines has 16 rows (one missing-fertilizer crop dropped)',
    () async {
      final rows = await db.select(db.agronomicGuidelines).get();
      expect(rows.length, 16);
    },
  );

  test('crop_calendar has 71 rows; 11 flagged hasCompleteData=0', () async {
    final rows = await db.select(db.cropCalendar).get();
    expect(rows.length, 71);
    final incomplete = rows.where((r) => r.hasCompleteData == 0).length;
    expect(incomplete, 11);
  });
}
