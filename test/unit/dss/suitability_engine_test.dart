import 'package:flutter_test/flutter_test.dart';

import 'package:smart_farming_dss/domain/dss/suitability_engine.dart';
import 'package:smart_farming_dss/domain/dss/suitability_tier.dart';
import 'package:smart_farming_dss/domain/entities/production_stat.dart';

ProductionStat _stat(
  int cropId, {
  double? area,
  double? yield_,
  double? production,
}) {
  return ProductionStat(
    id: cropId,
    cropId: cropId,
    isNationalTotal: false,
    citationKey: 'mail_production_area_1403',
    provinceId: 7,
    areaHa: area,
    yieldTPerHa: yield_,
    productionT: production,
  );
}

void main() {
  group('SuitabilityEngine.rankProvince', () {
    test('returns warning with empty input', () {
      final r = SuitabilityEngine.rankProvince(
        provinceProductionStats: const [],
      );
      expect(r.rankings, isEmpty);
      expect(r.warnings.single.code, 'noProductionData');
    });

    test('crop with zero production → notRecommended', () {
      final r = SuitabilityEngine.rankProvince(
        provinceProductionStats: [_stat(1, production: 0)],
      );
      expect(r.rankings.single.tier, SuitabilityTier.notRecommended);
    });

    test('top-quartile producer with yield ≥ national → excellent', () {
      final r = SuitabilityEngine.rankProvince(
        provinceProductionStats: [
          _stat(1, production: 1000, yield_: 4),
          _stat(2, production: 100, yield_: 2),
          _stat(3, production: 50, yield_: 1),
          _stat(4, production: 10, yield_: 0.5),
        ],
        nationalYields: {1: 3, 2: 2.5, 3: 1.5, 4: 1},
      );
      final crop1 = r.rankings.firstWhere((x) => x.cropId == 1);
      expect(crop1.tier, SuitabilityTier.excellent);
    });

    test('top-quartile producer with low yield → good (not excellent)', () {
      final r = SuitabilityEngine.rankProvince(
        provinceProductionStats: [
          _stat(1, production: 1000, yield_: 1),
          _stat(2, production: 100, yield_: 2),
          _stat(3, production: 50, yield_: 1),
          _stat(4, production: 10, yield_: 0.5),
        ],
        nationalYields: {1: 5, 2: 2.5, 3: 1.5, 4: 1},
      );
      final crop1 = r.rankings.firstWhere((x) => x.cropId == 1);
      expect(crop1.tier, isNot(SuitabilityTier.excellent));
      // crop1 share = 1000/1160 ≈ 86% → well above 1% → good.
      expect(crop1.tier, SuitabilityTier.good);
    });

    test('share ≥ 1% maps to good', () {
      final r = SuitabilityEngine.rankProvince(
        provinceProductionStats: [
          _stat(1, production: 1000, yield_: 1),
          _stat(2, production: 50, yield_: 1), // 50/1050 ≈ 4.7%
        ],
      );
      final crop2 = r.rankings.firstWhere((x) => x.cropId == 2);
      expect(
        crop2.tier,
        anyOf(SuitabilityTier.good, SuitabilityTier.excellent),
      );
    });

    test('share between 0 and 1% maps to possible', () {
      final r = SuitabilityEngine.rankProvince(
        provinceProductionStats: [
          _stat(1, production: 100000, yield_: 3),
          _stat(2, production: 100, yield_: 3), // 100/100100 ≈ 0.099%
        ],
      );
      final crop2 = r.rankings.firstWhere((x) => x.cropId == 2);
      expect(crop2.tier, SuitabilityTier.possible);
    });

    test('null national yield treats yield gate as passing', () {
      final r = SuitabilityEngine.rankProvince(
        provinceProductionStats: [
          _stat(1, production: 1000, yield_: 1),
          _stat(2, production: 100, yield_: 1),
          _stat(3, production: 50, yield_: 1),
          _stat(4, production: 10, yield_: 1),
        ],
      );
      final crop1 = r.rankings.firstWhere((x) => x.cropId == 1);
      expect(crop1.tier, SuitabilityTier.excellent);
    });

    test('rankings are sorted by tier then share desc then id', () {
      final r = SuitabilityEngine.rankProvince(
        provinceProductionStats: [
          _stat(1, production: 0),
          _stat(2, production: 100, yield_: 2),
          _stat(3, production: 1000, yield_: 5),
        ],
        nationalYields: {2: 1, 3: 1},
      );
      expect(r.rankings.first.cropId, 3); // excellent
      expect(r.rankings.last.cropId, 1); // notRecommended
    });
  });

  group('SuitabilityEngine property tests', () {
    test('share sums to 1.0 across positive-production rows', () {
      final stats = [
        _stat(1, production: 100, yield_: 1),
        _stat(2, production: 200, yield_: 1),
        _stat(3, production: 300, yield_: 1),
        _stat(4, production: 400, yield_: 1),
      ];
      final r = SuitabilityEngine.rankProvince(provinceProductionStats: stats);
      final total = r.rankings.fold<double>(
        0,
        (acc, x) => acc + x.provincialShare,
      );
      expect(total, closeTo(1.0, 1e-9));
    });

    test('every tier value is one of the four enum members', () {
      final stats = List.generate(
        100,
        (i) => _stat(i, production: i.toDouble(), yield_: 1),
      );
      final r = SuitabilityEngine.rankProvince(provinceProductionStats: stats);
      for (final ranking in r.rankings) {
        expect(SuitabilityTier.values, contains(ranking.tier));
      }
    });
  });
}
