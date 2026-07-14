import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:smart_farming_dss/app/providers.dart';
import 'package:smart_farming_dss/domain/dss/suitability_tier.dart';
import 'package:smart_farming_dss/domain/entities/crop.dart';
import 'package:smart_farming_dss/domain/entities/production_stat.dart';
import 'package:smart_farming_dss/domain/repositories/crop_repository.dart';
import 'package:smart_farming_dss/domain/repositories/production_repository.dart';
import 'package:smart_farming_dss/features/plan/best_for_province/best_for_province_providers.dart';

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

class _FakeProductionRepo implements ProductionRepository {
  _FakeProductionRepo({
    this.byProvince = const {},
    this.nationalByCrop = const {},
  });
  final Map<int, List<ProductionStat>> byProvince;
  final Map<int, ProductionStat?> nationalByCrop;
  @override
  Future<List<ProductionStat>> forProvince(int provinceId) async =>
      byProvince[provinceId] ?? const [];
  @override
  Future<List<ProductionStat>> forCrop(int cropId) async => const [];
  @override
  Future<ProductionStat?> nationalTotalForCrop(int cropId) async =>
      nationalByCrop[cropId];
}

void main() {
  group('bestForProvinceRankingsProvider', () {
    test('returns empty list when no province selected', () async {
      final c = ProviderContainer(
        overrides: [
          bestForProvinceSelectedProvider.overrideWith((ref) => null),
        ],
      );
      addTearDown(c.dispose);
      final out = await c.read(bestForProvinceRankingsProvider.future);
      expect(out, isEmpty);
    });

    test('tiers crops by share + yield gate', () async {
      const wheat = Crop(id: 1, canonicalDari: 'گندم', verifiedByExpert: false);
      const barley = Crop(id: 2, canonicalDari: 'جو', verifiedByExpert: false);
      const rice = Crop(id: 3, canonicalDari: 'برنج', verifiedByExpert: false);
      final c = ProviderContainer(
        overrides: [
          cropRepositoryProvider.overrideWithValue(
            _FakeCropRepo({1: wheat, 2: barley, 3: rice}),
          ),
          productionRepositoryProvider.overrideWithValue(
            _FakeProductionRepo(
              byProvince: const {
                7: [
                  ProductionStat(
                    id: 1,
                    cropId: 1,
                    provinceId: 7,
                    isNationalTotal: false,
                    citationKey: 'mail_production_1403',
                    yieldTPerHa: 3,
                    productionT: 1000, // dominant
                  ),
                  ProductionStat(
                    id: 2,
                    cropId: 2,
                    provinceId: 7,
                    isNationalTotal: false,
                    citationKey: 'mail_production_1403',
                    yieldTPerHa: 1,
                    productionT: 50, // ≥1% of 1050 = good
                  ),
                  ProductionStat(
                    id: 3,
                    cropId: 3,
                    provinceId: 7,
                    isNationalTotal: false,
                    citationKey: 'mail_production_1403',
                    yieldTPerHa: 1,
                    productionT: 0, // notRecommended
                  ),
                ],
              },
              nationalByCrop: const {
                1: ProductionStat(
                  id: 100,
                  cropId: 1,
                  isNationalTotal: true,
                  citationKey: 'mail_production_1403',
                  yieldTPerHa: 2,
                ),
                2: ProductionStat(
                  id: 101,
                  cropId: 2,
                  isNationalTotal: true,
                  citationKey: 'mail_production_1403',
                  yieldTPerHa: 1.5,
                ),
              },
            ),
          ),
          bestForProvinceSelectedProvider.overrideWith((ref) => 7),
        ],
      );
      addTearDown(c.dispose);

      final out = await c.read(bestForProvinceRankingsProvider.future);
      // Wheat: top quartile + yield ≥ national → excellent.
      // Barley: ≥1% but below national yield → good.
      // Rice: production = 0 → notRecommended.
      final tiers = {for (final r in out) r.crop.id: r.tier};
      expect(tiers[1], SuitabilityTier.excellent);
      expect(tiers[2], SuitabilityTier.good);
      expect(tiers[3], SuitabilityTier.notRecommended);
    });
  });
}
