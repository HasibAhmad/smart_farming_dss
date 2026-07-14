import 'package:flutter_test/flutter_test.dart';

import 'package:smart_farming_dss/domain/dss/calendar_status.dart';
import 'package:smart_farming_dss/domain/dss/recommendation.dart';
import 'package:smart_farming_dss/domain/dss/solar_hijri_date.dart';
import 'package:smart_farming_dss/domain/dss/yield_goal.dart';
import 'package:smart_farming_dss/domain/entities/agronomic_guideline.dart';
import 'package:smart_farming_dss/domain/entities/calendar_window.dart';
import 'package:smart_farming_dss/domain/entities/climate_zone.dart';
import 'package:smart_farming_dss/domain/entities/crop.dart';
import 'package:smart_farming_dss/domain/entities/production_stat.dart';
import 'package:smart_farming_dss/domain/entities/rotation_principle.dart';
import 'package:smart_farming_dss/domain/entities/rotation_rule.dart';
import 'package:smart_farming_dss/domain/entities/soil_type.dart';
import 'package:smart_farming_dss/domain/repositories/agronomic_guideline_repository.dart';
import 'package:smart_farming_dss/domain/repositories/calendar_repository.dart';
import 'package:smart_farming_dss/domain/repositories/crop_repository.dart';
import 'package:smart_farming_dss/domain/repositories/production_repository.dart';
import 'package:smart_farming_dss/domain/repositories/rotation_repository.dart';
import 'package:smart_farming_dss/domain/repositories/soil_repository.dart';
import 'package:smart_farming_dss/domain/usecases/build_recommendation.dart';

class _FakeCropRepo implements CropRepository {
  _FakeCropRepo(this._byId);
  final Map<int, Crop> _byId;
  @override
  Future<List<Crop>> getAll() async => _byId.values.toList();
  @override
  Future<Crop?> getById(int cropId) async => _byId[cropId];
  @override
  Future<Crop?> resolveByDariName(String name) async => null;
}

class _FakeAgronomicRepo implements AgronomicGuidelineRepository {
  _FakeAgronomicRepo(this._byCrop);
  final Map<int, AgronomicGuideline?> _byCrop;
  @override
  Future<AgronomicGuideline?> getForCrop(int cropId) async => _byCrop[cropId];
}

class _FakeCalendarRepo implements CalendarRepository {
  _FakeCalendarRepo(this._byCrop);
  final Map<int, CalendarWindow?> _byCrop;
  @override
  Future<CalendarWindow?> getForCrop(int cropId) async => _byCrop[cropId];
  @override
  Future<List<CalendarWindow>> getAllWithCompleteData() async =>
      _byCrop.values.whereType<CalendarWindow>().toList();
}

class _FakeRotationRepo implements RotationRepository {
  _FakeRotationRepo(this._rules);
  final List<RotationRule> _rules;
  @override
  Future<RotationRule?> rule({
    required int predecessorCropId,
    required int successorCropId,
  }) async {
    for (final r in _rules) {
      if (r.predecessorCropId == predecessorCropId &&
          r.successorCropId == successorCropId) {
        return r;
      }
    }
    return null;
  }

  @override
  Future<List<RotationRule>> successorsOf(int predecessorCropId) async =>
      _rules.where((r) => r.predecessorCropId == predecessorCropId).toList();

  @override
  Future<List<RotationPrinciple>> getAllPrinciples() async => const [];
}

class _FakeSoilRepo implements SoilRepository {
  _FakeSoilRepo(this._mults);
  final Map<int, ({double urea, double dap, double organic})> _mults;
  @override
  Future<List<SoilType>> getAllSimpleTypes() async => const [];
  @override
  Future<SoilType?> getSimpleTypeById(int id) async => null;
  @override
  Future<({double urea, double dap, double organic})> getFertilizerMultipliers(
    int soilSimpleId,
  ) async => _mults[soilSimpleId] ?? const (urea: 1.0, dap: 1.0, organic: 1.0);
}

class _FakeProductionRepo implements ProductionRepository {
  _FakeProductionRepo({
    required this.byProvince,
    required this.byCrop,
    required this.nationalByCrop,
  });
  final Map<int, List<ProductionStat>> byProvince;
  final Map<int, List<ProductionStat>> byCrop;
  final Map<int, ProductionStat?> nationalByCrop;
  @override
  Future<List<ProductionStat>> forProvince(int provinceId) async =>
      byProvince[provinceId] ?? const [];
  @override
  Future<List<ProductionStat>> forCrop(int cropId) async =>
      byCrop[cropId] ?? const [];
  @override
  Future<ProductionStat?> nationalTotalForCrop(int cropId) async =>
      nationalByCrop[cropId];
}

void main() {
  group('BuildRecommendation', () {
    late BuildRecommendation useCase;

    setUp(() {
      const wheat = Crop(
        id: 1,
        canonicalDari: 'گندم',
        canonicalEnglish: 'Wheat',
        cropFamily: 'Poaceae',
        verifiedByExpert: false,
      );
      const barley = Crop(
        id: 2,
        canonicalDari: 'جو',
        canonicalEnglish: 'Barley',
        cropFamily: 'Poaceae',
        verifiedByExpert: false,
      );
      const guideline = AgronomicGuideline(
        id: 1,
        cropId: 1,
        citationKey: 'mail_agronomic_1403',
        ureaKgPerJerib: 50,
        dapKgPerJerib: 30,
        organicTonsPerJerib: 1.6,
      );
      const calendar = CalendarWindow(
        id: 1,
        cropId: 1,
        hasCompleteData: true,
        citationKey: 'mail_calendar_1403',
        sowStart: CalendarPoint(week: 1, month: 8),
        sowEnd: CalendarPoint(week: 4, month: 8),
        harvestStart: CalendarPoint(week: 1, month: 4),
      );
      useCase = BuildRecommendation(
        cropRepo: _FakeCropRepo({1: wheat, 2: barley}),
        agronomicRepo: _FakeAgronomicRepo({1: guideline, 2: null}),
        calendarRepo: _FakeCalendarRepo({1: calendar, 2: null}),
        rotationRepo: _FakeRotationRepo(const []),
        soilRepo: _FakeSoilRepo({2: (urea: 1.0, dap: 1.0, organic: 1.0)}),
        productionRepo: _FakeProductionRepo(
          byProvince: {
            7: const [
              ProductionStat(
                id: 1,
                cropId: 1,
                provinceId: 7,
                isNationalTotal: false,
                citationKey: 'mail_production_1403',
                yieldTPerHa: 2.5,
                productionT: 1000,
              ),
            ],
          },
          byCrop: const {},
          nationalByCrop: const {
            1: ProductionStat(
              id: 100,
              cropId: 1,
              isNationalTotal: true,
              citationKey: 'mail_production_1403',
              yieldTPerHa: 2,
            ),
          },
        ),
      );
    });

    test('produces all blocks for wheat with full inputs', () async {
      final rec = await useCase.call(
        inputs: const RecommendationInputs(
          cropId: 1,
          areaJerib: 5,
          climateZone: ClimateZone.temperate,
          yieldGoal: YieldGoal.plus20,
          provinceId: 7,
          soilSimpleId: 2,
          today: SolarHijriDate(year: 1404, month: 8, day: 15),
        ),
        id: 'rec_test',
      );

      expect(rec.fertilizer, isNotNull);
      expect(rec.fertilizer!.ureaKgTotal, closeTo(275, 0.001));
      expect(rec.calendar, isNotNull);
      expect(rec.calendar!.status, CalendarStatus.windowOpen);
      expect(rec.benchmark, isNotNull);
      expect(rec.benchmark!.provincialAverageTPerHa, 2.5);
      expect(rec.benchmark!.nationalAverageTPerHa, 2.0);
      expect(rec.market, isNotNull);
      expect(rec.market!.sourceYearSolarHijri, '1403');
      // Citation set is deduplicated.
      final keys = rec.citations.map((c) => c.key).toList();
      expect(keys.toSet().length, keys.length);
      expect(keys, contains('mail_agronomic_1403'));
      expect(keys, contains('mail_crop_calendar_1403'));
      expect(keys, contains('mail_imports_1403'));
    });

    test('rotation block appears only when previousCropId is set', () async {
      final without = await useCase.call(
        inputs: const RecommendationInputs(
          cropId: 1,
          areaJerib: 5,
          climateZone: ClimateZone.temperate,
          yieldGoal: YieldGoal.provincialAverage,
        ),
        id: 'rec_a',
      );
      expect(without.rotation, isNull);

      final withPrev = await useCase.call(
        inputs: const RecommendationInputs(
          cropId: 1,
          areaJerib: 5,
          climateZone: ClimateZone.temperate,
          yieldGoal: YieldGoal.provincialAverage,
          previousCropId: 2, // both Poaceae → heuristic same family → -2
        ),
        id: 'rec_b',
      );
      expect(withPrev.rotation, isNotNull);
      expect(withPrev.rotation!.score, -2);
      expect(withPrev.rotation!.fromHeuristic, isTrue);
    });

    test('emits noAgronomicData blocker when guideline missing', () async {
      final rec = await useCase.call(
        inputs: const RecommendationInputs(
          cropId: 2, // null guideline
          areaJerib: 5,
          climateZone: ClimateZone.temperate,
          yieldGoal: YieldGoal.provincialAverage,
        ),
        id: 'rec_c',
      );
      expect(rec.fertilizer, isNull);
      expect(rec.warnings.any((w) => w.code == 'noAgronomicData'), isTrue);
    });
  });
}
