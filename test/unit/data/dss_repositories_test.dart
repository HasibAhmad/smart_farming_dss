import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import 'package:smart_farming_dss/data/db/dss_database.dart';
import 'package:smart_farming_dss/data/repositories_impl/drift_agronomic_guideline_repository.dart';
import 'package:smart_farming_dss/data/repositories_impl/drift_calendar_repository.dart';
import 'package:smart_farming_dss/data/repositories_impl/drift_crop_repository.dart';
import 'package:smart_farming_dss/data/repositories_impl/drift_production_repository.dart';
import 'package:smart_farming_dss/data/repositories_impl/drift_province_repository.dart';
import 'package:smart_farming_dss/data/repositories_impl/drift_rotation_repository.dart';
import 'package:smart_farming_dss/data/repositories_impl/drift_soil_repository.dart';
import 'package:smart_farming_dss/domain/entities/climate_zone.dart';

/// Repository pass-through tests against the real bundled `dss.db`.
/// The bundled file is copied to a temp location so Drift's metadata writes
/// don't dirty the canonical pipeline output.
void main() {
  late File tempDb;
  late DssDatabase db;

  setUpAll(() {
    final source = File('assets/data/dss.db');
    if (!source.existsSync()) {
      fail('Bundled dss.db missing — run scripts/run_pipeline.sh first.');
    }
    final tempDir = Directory.systemTemp.createTempSync('dss_repo_test_');
    tempDb = File('${tempDir.path}/dss.db')
      ..writeAsBytesSync(source.readAsBytesSync());
    db = DssDatabase.openFile(tempDb);
  });

  tearDownAll(() async {
    await db.close();
    try {
      tempDb.parent.deleteSync(recursive: true);
    } on FileSystemException {
      // Windows file-lock cleanup quirk; non-fatal.
    }
  });

  group('DriftCropRepository', () {
    test('getAll returns 74 canonical crops mapped to entities', () async {
      final repo = DriftCropRepository(db);
      final all = await repo.getAll();
      expect(all.length, 74);
      final wheat = all.firstWhere((c) => c.canonicalEnglish == 'Wheat');
      expect(wheat.scientificName, 'Triticum aestivum');
      expect(wheat.verifiedByExpert, isFalse);
    });

    test('getById returns the matching crop or null', () async {
      final repo = DriftCropRepository(db);
      final wheat = await repo.getById(1);
      expect(wheat, isNotNull);
      expect(wheat!.canonicalDari, 'گندم');
      expect(await repo.getById(99999), isNull);
    });

    test('resolveByDariName finds canonical names', () async {
      final repo = DriftCropRepository(db);
      final crop = await repo.resolveByDariName('گندم');
      expect(crop, isNotNull);
      expect(crop!.canonicalEnglish, 'Wheat');
    });

    test('resolveByDariName returns null for unknown names', () async {
      final repo = DriftCropRepository(db);
      expect(await repo.resolveByDariName('not a real crop'), isNull);
    });
  });

  group('DriftProvinceRepository', () {
    test('getAll returns all 34 provinces with valid climate enums', () async {
      final repo = DriftProvinceRepository(db);
      final all = await repo.getAll();
      expect(all.length, 34);
      final zones = all.map((p) => p.defaultClimateZone).toSet();
      expect(
        zones,
        containsAll(<ClimateZone>{
          ClimateZone.cold,
          ClimateZone.warm,
          ClimateZone.temperate,
        }),
      );
    });

    test('getById returns null when province does not exist', () async {
      final repo = DriftProvinceRepository(db);
      expect(await repo.getById(99999), isNull);
    });
  });

  group('DriftSoilRepository', () {
    test('getAllSimpleTypes returns the 4 farmer-facing classes', () async {
      final repo = DriftSoilRepository(db);
      expect((await repo.getAllSimpleTypes()).length, 4);
    });

    test(
      'getFertilizerMultipliers defaults to (1,1,1) for unknown ids',
      () async {
        final repo = DriftSoilRepository(db);
        final mult = await repo.getFertilizerMultipliers(99999);
        expect(mult.urea, 1.0);
        expect(mult.dap, 1.0);
        expect(mult.organic, 1.0);
      },
    );

    test(
      'getFertilizerMultipliers returns real row for known soil id',
      () async {
        final repo = DriftSoilRepository(db);
        // Soil id 1 (sandy) exists per the pipeline output.
        final mult = await repo.getFertilizerMultipliers(1);
        expect(mult.urea, greaterThan(0));
      },
    );
  });

  group('DriftAgronomicGuidelineRepository', () {
    test(
      'getForCrop returns wheat guideline with the documented values',
      () async {
        final repo = DriftAgronomicGuidelineRepository(db);
        final wheat = await repo.getForCrop(1); // wheat
        expect(wheat, isNotNull);
        expect(wheat!.ureaKgPerJerib, 50);
        expect(wheat.dapKgPerJerib, 30);
        expect(wheat.organicTonsPerJerib, 1.6);
      },
    );

    test('getForCrop returns null for crops without agronomic data', () async {
      final repo = DriftAgronomicGuidelineRepository(db);
      expect(await repo.getForCrop(99999), isNull);
    });
  });

  group('DriftCalendarRepository', () {
    test('getForCrop returns a window when present', () async {
      final repo = DriftCalendarRepository(db);
      final wheat = await repo.getForCrop(1);
      expect(wheat, isNotNull);
      // Wheat has full timing data per the MAIL calendar.
      expect(wheat!.hasCompleteData, isTrue);
    });
  });

  group('DriftProductionRepository', () {
    test(
      'forCrop returns province rows excluding the national total',
      () async {
        final repo = DriftProductionRepository(db);
        final wheatByProvince = await repo.forCrop(1);
        expect(wheatByProvince, isNotEmpty);
        expect(
          wheatByProvince.every((s) => s.isNationalTotal == false),
          isTrue,
        );
      },
    );

    test(
      'nationalTotalForCrop returns null with the current pipeline output',
      () async {
        // The MAIL Excel has a "مجموع کل ولایات" national-totals row, but
        // pipeline stage 04 does not currently extract it (see
        // open-questions.md entry "Pipeline: national totals not extracted
        // from production_area"). The repository contract supports it, so
        // once stage 04 is updated this test should flip to
        // `expect(national, isNotNull)`.
        final repo = DriftProductionRepository(db);
        expect(await repo.nationalTotalForCrop(1), isNull);
      },
    );
  });

  group('DriftRotationRepository', () {
    test('successorsOf returns rules for a known predecessor', () async {
      final repo = DriftRotationRepository(db);
      final wheatSuccessors = await repo.successorsOf(1);
      expect(wheatSuccessors, isNotEmpty);
      expect(
        wheatSuccessors.every((r) => r.score >= -2 && r.score <= 2),
        isTrue,
      );
    });

    test('rule returns null for unknown pair', () async {
      final repo = DriftRotationRepository(db);
      expect(
        await repo.rule(predecessorCropId: 99998, successorCropId: 99999),
        isNull,
      );
    });
  });
}
