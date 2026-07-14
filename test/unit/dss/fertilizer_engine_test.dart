import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';

import 'package:smart_farming_dss/domain/dss/fertilizer_engine.dart';
import 'package:smart_farming_dss/domain/dss/recommendation_warning.dart';
import 'package:smart_farming_dss/domain/dss/yield_goal.dart';
import 'package:smart_farming_dss/domain/entities/agronomic_guideline.dart';

const _neutralSoil = (urea: 1.0, dap: 1.0, organic: 1.0);

AgronomicGuideline _wheat({
  double? urea = 50,
  double? dap = 30,
  double? organic = 1.6,
  double? drillMin = 80,
  double? drillMax = 100,
  double? broadcastMin = 100,
  double? broadcastMax = 120,
}) {
  return AgronomicGuideline(
    id: 1,
    cropId: 1,
    citationKey: 'mail_agronomic_1403',
    ureaKgPerJerib: urea,
    dapKgPerJerib: dap,
    organicTonsPerJerib: organic,
    seedDrillKgMin: drillMin,
    seedDrillKgMax: drillMax,
    seedBroadcastKgMin: broadcastMin,
    seedBroadcastKgMax: broadcastMax,
  );
}

void main() {
  group('FertilizerEngine.compute', () {
    test('worked example matches CLAUDE.md §5.2 exactly', () {
      final result = FertilizerEngine.compute(
        guideline: _wheat(),
        areaJerib: 5,
        soilMultipliers: _neutralSoil,
        yieldGoal: YieldGoal.plus20,
      );
      final fert = result.fertilizer!;
      expect(fert.ureaKgPerJerib, closeTo(55, 0.001));
      expect(fert.dapKgPerJerib, closeTo(33, 0.001));
      expect(fert.organicTonsPerJerib, closeTo(1.76, 0.001));
      expect(fert.ureaKgTotal, closeTo(275, 0.001));
      expect(fert.dapKgTotal, closeTo(165, 0.001));
      expect(fert.organicTonsTotal, closeTo(8.8, 0.001));
    });

    test('returns blocker warning when guideline is null', () {
      final result = FertilizerEngine.compute(
        guideline: null,
        areaJerib: 1,
        soilMultipliers: _neutralSoil,
        yieldGoal: YieldGoal.provincialAverage,
      );
      expect(result.fertilizer, isNull);
      expect(result.seed, isNull);
      expect(result.warnings.single.code, 'noAgronomicData');
      expect(result.warnings.single.severity, WarningSeverity.blocker);
    });

    test('returns blocker warning when every column is null', () {
      final result = FertilizerEngine.compute(
        guideline: const AgronomicGuideline(
          id: 99,
          cropId: 99,
          citationKey: 'mail_agronomic_1403',
        ),
        areaJerib: 1,
        soilMultipliers: _neutralSoil,
        yieldGoal: YieldGoal.provincialAverage,
      );
      expect(result.fertilizer, isNull);
      expect(result.seed, isNull);
      expect(result.warnings.single.code, 'noAgronomicData');
    });

    test('rejects negative area', () {
      expect(
        () => FertilizerEngine.compute(
          guideline: _wheat(),
          areaJerib: -1,
          soilMultipliers: _neutralSoil,
          yieldGoal: YieldGoal.provincialAverage,
        ),
        throwsArgumentError,
      );
    });

    test('zero area produces zero totals but keeps per-jerib values', () {
      final result = FertilizerEngine.compute(
        guideline: _wheat(),
        areaJerib: 0,
        soilMultipliers: _neutralSoil,
        yieldGoal: YieldGoal.provincialAverage,
      );
      expect(result.fertilizer!.ureaKgPerJerib, 50);
      expect(result.fertilizer!.ureaKgTotal, 0);
    });

    test('skips fertilizer block but emits seed block when only seeds set', () {
      final result = FertilizerEngine.compute(
        guideline: _wheat(urea: null, dap: null, organic: null),
        areaJerib: 2,
        soilMultipliers: _neutralSoil,
        yieldGoal: YieldGoal.provincialAverage,
      );
      expect(result.fertilizer, isNull);
      expect(result.seed, isNotNull);
      expect(result.seed!.drillKgPerJeribMin, 80);
      expect(result.seed!.drillKgTotalMin, 160);
      expect(result.warnings, isEmpty);
    });

    test('skips seed block but emits fertilizer when only fertilizer set', () {
      final result = FertilizerEngine.compute(
        guideline: _wheat(
          drillMin: null,
          drillMax: null,
          broadcastMin: null,
          broadcastMax: null,
        ),
        areaJerib: 2,
        soilMultipliers: _neutralSoil,
        yieldGoal: YieldGoal.provincialAverage,
      );
      expect(result.fertilizer, isNotNull);
      expect(result.seed, isNull);
    });

    test('soil multipliers apply per-nutrient', () {
      final result = FertilizerEngine.compute(
        guideline: _wheat(),
        areaJerib: 1,
        soilMultipliers: (urea: 1.2, dap: 0.9, organic: 1.5),
        yieldGoal: YieldGoal.provincialAverage,
      );
      final fert = result.fertilizer!;
      expect(fert.ureaKgPerJerib, closeTo(60, 0.001));
      expect(fert.dapKgPerJerib, closeTo(27, 0.001));
      expect(fert.organicTonsPerJerib, closeTo(2.4, 0.001));
      expect(
        result.citations.where((c) => c.key == 'fao_soil_atlas_2020'),
        hasLength(1),
      );
    });

    test('emits aboveProvincialP90 warning when target exceeds p90', () {
      final result = FertilizerEngine.compute(
        guideline: _wheat(),
        areaJerib: 1,
        soilMultipliers: _neutralSoil,
        yieldGoal: YieldGoal.plus40,
        yieldContext: const ProvincialYieldContext(
          provincialAverageTPerHa: 3,
          provincialP90TPerHa: 3.5,
        ),
      );
      // target = 3 × 1.40 = 4.2 > 3.5
      expect(
        result.warnings.any((w) => w.code == 'aboveProvincialP90'),
        isTrue,
      );
    });

    test('no warning when target stays within p90', () {
      final result = FertilizerEngine.compute(
        guideline: _wheat(),
        areaJerib: 1,
        soilMultipliers: _neutralSoil,
        yieldGoal: YieldGoal.plus20,
        yieldContext: const ProvincialYieldContext(
          provincialAverageTPerHa: 3,
          provincialP90TPerHa: 4,
        ),
      );
      expect(result.warnings, isEmpty);
    });
  });

  group('FertilizerEngine property tests', () {
    test('doubling area doubles every total within ±0.001', () {
      final base = FertilizerEngine.compute(
        guideline: _wheat(),
        areaJerib: 3,
        soilMultipliers: _neutralSoil,
        yieldGoal: YieldGoal.plus20,
      ).fertilizer!;
      final doubled = FertilizerEngine.compute(
        guideline: _wheat(),
        areaJerib: 6,
        soilMultipliers: _neutralSoil,
        yieldGoal: YieldGoal.plus20,
      ).fertilizer!;
      expect(doubled.ureaKgTotal, closeTo(base.ureaKgTotal! * 2, 0.001));
      expect(doubled.dapKgTotal, closeTo(base.dapKgTotal! * 2, 0.001));
      expect(
        doubled.organicTonsTotal,
        closeTo(base.organicTonsTotal! * 2, 0.001),
      );
    });

    test('per-jerib stays constant when only area changes', () {
      final rng = math.Random(42);
      for (var i = 0; i < 50; i++) {
        final area = rng.nextDouble() * 100 + 0.1;
        final result = FertilizerEngine.compute(
          guideline: _wheat(),
          areaJerib: area,
          soilMultipliers: _neutralSoil,
          yieldGoal: YieldGoal.provincialAverage,
        );
        expect(result.fertilizer!.ureaKgPerJerib, 50);
        expect(result.fertilizer!.dapKgPerJerib, 30);
        expect(result.fertilizer!.organicTonsPerJerib, 1.6);
      }
    });

    test('never throws on random valid inputs', () {
      final rng = math.Random(1);
      for (var i = 0; i < 200; i++) {
        final area = rng.nextDouble() * 1000;
        final goal = YieldGoal.values[rng.nextInt(YieldGoal.values.length)];
        final soil = (
          urea: 0.5 + rng.nextDouble(),
          dap: 0.5 + rng.nextDouble(),
          organic: 0.5 + rng.nextDouble(),
        );
        FertilizerEngine.compute(
          guideline: _wheat(),
          areaJerib: area,
          soilMultipliers: soil,
          yieldGoal: goal,
        );
      }
    });

    test('yield-goal modifier is monotonic for fertilizer dosage', () {
      double ureaFor(YieldGoal goal) => FertilizerEngine.compute(
        guideline: _wheat(),
        areaJerib: 1,
        soilMultipliers: _neutralSoil,
        yieldGoal: goal,
      ).fertilizer!.ureaKgPerJerib!;

      expect(
        ureaFor(YieldGoal.low),
        lessThan(ureaFor(YieldGoal.provincialAverage)),
      );
      expect(
        ureaFor(YieldGoal.provincialAverage),
        lessThan(ureaFor(YieldGoal.plus20)),
      );
      expect(ureaFor(YieldGoal.plus20), lessThan(ureaFor(YieldGoal.plus40)));
    });
  });
}
