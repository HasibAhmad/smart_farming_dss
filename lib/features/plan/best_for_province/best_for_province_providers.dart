import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:smart_farming_dss/app/providers.dart';
import 'package:smart_farming_dss/domain/dss/suitability_engine.dart';
import 'package:smart_farming_dss/domain/dss/suitability_tier.dart';
import 'package:smart_farming_dss/domain/entities/crop.dart';
import 'package:smart_farming_dss/features/today/active_farm_provider.dart';

/// Currently-selected province for the Best-for-Province tool. Defaults to
/// the active farm's province if one is set; otherwise the user picks via
/// the screen's province dropdown.
final bestForProvinceSelectedProvider = StateProvider<int?>((ref) {
  final farmAsync = ref.watch(activeFarmProvider);
  return farmAsync.maybeWhen(
    data: (farm) => farm?.provinceId,
    orElse: () => null,
  );
});

class BestForProvinceRow {
  const BestForProvinceRow({
    required this.crop,
    required this.tier,
    required this.provincialShare,
    this.provincialYieldTPerHa,
    this.nationalYieldTPerHa,
  });

  final Crop crop;
  final SuitabilityTier tier;
  final double provincialShare;
  final double? provincialYieldTPerHa;
  final double? nationalYieldTPerHa;
}

/// Tier-ranked crops for the selected province (CLAUDE.md §4.2.4).
final bestForProvinceRankingsProvider =
    FutureProvider<List<BestForProvinceRow>>((ref) async {
      final provinceId = ref.watch(bestForProvinceSelectedProvider);
      if (provinceId == null) return const [];

      final productionRepo = ref.watch(productionRepositoryProvider);
      final cropRepo = ref.watch(cropRepositoryProvider);

      final stats = await productionRepo.forProvince(provinceId);
      if (stats.isEmpty) return const [];

      // Pull national yields for every crop present so the engine can apply
      // the "yield ≥ national avg" gate on the excellent tier.
      final nationalYields = <int, double>{};
      for (final s in stats) {
        final national = await productionRepo.nationalTotalForCrop(s.cropId);
        final y = national?.yieldTPerHa;
        if (y != null) nationalYields[s.cropId] = y;
      }

      final result = SuitabilityEngine.rankProvince(
        provinceProductionStats: stats,
        nationalYields: nationalYields,
      );

      final crops = {for (final c in await cropRepo.getAll()) c.id: c};
      return [
        for (final r in result.rankings)
          if (crops[r.cropId] != null)
            BestForProvinceRow(
              crop: crops[r.cropId]!,
              tier: r.tier,
              provincialShare: r.provincialShare,
              provincialYieldTPerHa: r.provincialYieldTPerHa,
              nationalYieldTPerHa: r.nationalYieldTPerHa,
            ),
      ];
    });
