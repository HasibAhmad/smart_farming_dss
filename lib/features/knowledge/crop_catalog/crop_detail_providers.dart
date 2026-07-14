import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:smart_farming_dss/app/providers.dart';
import 'package:smart_farming_dss/domain/dss/recommendation.dart';
import 'package:smart_farming_dss/domain/dss/suitability_engine.dart';
import 'package:smart_farming_dss/domain/dss/suitability_tier.dart';
import 'package:smart_farming_dss/domain/entities/agronomic_guideline.dart';
import 'package:smart_farming_dss/domain/entities/calendar_window.dart';
import 'package:smart_farming_dss/domain/entities/crop.dart';
import 'package:smart_farming_dss/domain/entities/production_stat.dart';
import 'package:smart_farming_dss/domain/entities/rotation_rule.dart';
import 'package:smart_farming_dss/features/today/active_farm_provider.dart';

/// Per-crop, per-screen data bundle for the crop detail page. Joins the four
/// reference tables that all key on `crops.id` (agronomic guideline, calendar
/// window, production stats, rotation rules).
class CropDetailData {
  const CropDetailData({
    required this.crop,
    required this.guideline,
    required this.calendar,
    required this.productionByProvince,
    required this.bestPredecessors,
    required this.bestSuccessors,
    required this.activeFarmTier,
  });

  final Crop crop;
  final AgronomicGuideline? guideline;
  final CalendarWindow? calendar;
  final List<ProductionStat> productionByProvince;
  final List<RotationRule> bestPredecessors;
  final List<RotationRule> bestSuccessors;
  final SuitabilityTier? activeFarmTier;
}

final cropDetailProvider = FutureProvider.family<CropDetailData, int>((
  ref,
  cropId,
) async {
  final cropRepo = ref.watch(cropRepositoryProvider);
  final agroRepo = ref.watch(agronomicGuidelineRepositoryProvider);
  final calRepo = ref.watch(calendarRepositoryProvider);
  final prodRepo = ref.watch(productionRepositoryProvider);
  final rotRepo = ref.watch(rotationRepositoryProvider);

  final crop = await cropRepo.getById(cropId);
  if (crop == null) {
    throw StateError('Crop not found: $cropId');
  }
  final guideline = await agroRepo.getForCrop(cropId);
  final calendar = await calRepo.getForCrop(cropId);
  final production = await prodRepo.forCrop(cropId);

  // Sort provinces by area (most farmed first).
  production.sort((a, b) => (b.areaHa ?? 0).compareTo(a.areaHa ?? 0));

  // For rotation: keep top successors AND surface predecessors that score
  // well WITH this crop as their successor.
  final allCrops = await cropRepo.getAll();
  final successors = <RotationRule>[];
  final predecessors = <RotationRule>[];
  for (final other in allCrops) {
    if (other.id == cropId) continue;
    final asSuccessor = await rotRepo.rule(
      predecessorCropId: cropId,
      successorCropId: other.id,
    );
    if (asSuccessor != null && asSuccessor.score > 0) {
      successors.add(asSuccessor);
    }
    final asPredecessor = await rotRepo.rule(
      predecessorCropId: other.id,
      successorCropId: cropId,
    );
    if (asPredecessor != null && asPredecessor.score > 0) {
      predecessors.add(asPredecessor);
    }
  }
  successors.sort((a, b) => b.score.compareTo(a.score));
  predecessors.sort((a, b) => b.score.compareTo(a.score));

  // Suitability tier for the active farm's province (if any).
  SuitabilityTier? tier;
  final activeFarm = await ref.watch(activeFarmProvider.future);
  if (activeFarm != null) {
    final farmProvinceStats = await prodRepo.forProvince(activeFarm.provinceId);
    final nationalForCrops = <int, double>{};
    for (final s in farmProvinceStats) {
      final nat = await prodRepo.nationalTotalForCrop(s.cropId);
      if (nat?.yieldTPerHa != null) {
        nationalForCrops[s.cropId] = nat!.yieldTPerHa!;
      }
    }
    final result = SuitabilityEngine.rankProvince(
      provinceProductionStats: farmProvinceStats,
      nationalYields: nationalForCrops,
    );
    tier = result.rankings
        .firstWhere(
          (r) => r.cropId == cropId,
          orElse: () => SuitabilityRanking(
            cropId: cropId,
            tier: SuitabilityTier.notRecommended,
            provincialShare: 0,
          ),
        )
        .tier;
  }

  return CropDetailData(
    crop: crop,
    guideline: guideline,
    calendar: calendar,
    productionByProvince: production,
    bestPredecessors: predecessors.take(5).toList(),
    bestSuccessors: successors.take(5).toList(),
    activeFarmTier: tier,
  );
});
