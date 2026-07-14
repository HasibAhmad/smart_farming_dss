import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:smart_farming_dss/app/providers.dart';
import 'package:smart_farming_dss/domain/dss/recommendation.dart';
import 'package:smart_farming_dss/domain/entities/diary_entry.dart';
import 'package:smart_farming_dss/domain/entities/farm.dart';
import 'package:smart_farming_dss/features/today/active_farm_provider.dart';

/// Aggregate stats summary used by the Insights "Aggregate stats" block.
class InsightsAggregate {
  const InsightsAggregate({
    required this.totalFarms,
    required this.totalAreaJerib,
    required this.totalPlans,
    required this.cumulativeUreaKg,
    required this.cumulativeDapKg,
    required this.cumulativeOrganicTons,
    required this.languageBreakdown,
    required this.plansPerMonth,
  });

  final int totalFarms;
  final double totalAreaJerib;
  final int totalPlans;
  final double cumulativeUreaKg;
  final double cumulativeDapKg;
  final double cumulativeOrganicTons;
  final Map<String, int> languageBreakdown;
  final Map<String, int> plansPerMonth; // 'YYYY-MM' → count
}

final allRecommendationsProvider = FutureProvider<List<Recommendation>>(
  (ref) => ref.watch(recommendationsRepositoryProvider).getAll(),
);

final insightsAggregateProvider = FutureProvider<InsightsAggregate>((
  ref,
) async {
  final farms = await ref.watch(allFarmsProvider.future);
  final recs = await ref.watch(allRecommendationsProvider.future);

  final totalArea = farms.fold<double>(0, (acc, f) => acc + f.areaJerib);
  var urea = 0.0;
  var dap = 0.0;
  var organic = 0.0;
  for (final r in recs) {
    urea += r.fertilizer?.ureaKgTotal ?? 0;
    dap += r.fertilizer?.dapKgTotal ?? 0;
    organic += r.fertilizer?.organicTonsTotal ?? 0;
  }

  // Language breakdown is captured at save-time on the row, not in the
  // payload. Until Phase 13 surfaces the row metadata, derive from the
  // payload's inputs (best-effort): empty map.
  final langs = <String, int>{};

  final perMonth = <String, int>{};
  for (final r in recs) {
    final y = r.generatedAt.year.toString().padLeft(4, '0');
    final m = r.generatedAt.month.toString().padLeft(2, '0');
    final key = '$y-$m';
    perMonth[key] = (perMonth[key] ?? 0) + 1;
  }

  return InsightsAggregate(
    totalFarms: farms.length,
    totalAreaJerib: totalArea,
    totalPlans: recs.length,
    cumulativeUreaKg: urea,
    cumulativeDapKg: dap,
    cumulativeOrganicTons: organic,
    languageBreakdown: langs,
    plansPerMonth: perMonth,
  );
});

/// Yield benchmarking row: one entry per logged actual-yield diary record.
class YieldBenchmarkRow {
  const YieldBenchmarkRow({
    required this.entry,
    required this.farm,
    required this.cropId,
    this.actualYieldT,
    this.targetYieldTPerHa,
    this.provincialAverageTPerHa,
    this.nationalAverageTPerHa,
    this.areaJerib,
  });

  final DiaryEntry entry;
  final Farm farm;
  final int cropId;
  final double? actualYieldT;
  final double? targetYieldTPerHa;
  final double? provincialAverageTPerHa;
  final double? nationalAverageTPerHa;
  final double? areaJerib;

  /// `actualYieldT / area_in_ha` so the result is in t/ha for direct
  /// comparison with the provincial/national averages.
  double? get actualTPerHa {
    if (actualYieldT == null || areaJerib == null || areaJerib == 0) {
      return null;
    }
    final ha = areaJerib! * 0.2; // CLAUDE.md: 1 jerib = 0.2 ha
    return actualYieldT! / ha;
  }
}

final yieldBenchmarkRowsProvider = FutureProvider<List<YieldBenchmarkRow>>((
  ref,
) async {
  final farms = await ref.watch(allFarmsProvider.future);
  final diaryRepo = ref.watch(diaryRepositoryProvider);
  final prodRepo = ref.watch(productionRepositoryProvider);
  final recs = await ref.watch(allRecommendationsProvider.future);

  final out = <YieldBenchmarkRow>[];
  for (final f in farms) {
    final entries = await diaryRepo.forFarm(f.id);
    for (final e in entries.where((e) => e.actualYieldT != null)) {
      // Try to find a matching saved recommendation for this farm+crop to
      // surface the original target yield.
      final match = recs
          .where((r) => r.inputs.farmId == f.id && r.inputs.cropId == e.cropId)
          .toList();
      final target = match.isEmpty
          ? null
          : match.first.benchmark?.targetYieldTPerHa;

      // Provincial and national yield reference for the crop.
      final provStats = await prodRepo.forProvince(f.provinceId);
      final provincial = provStats
          .where((s) => s.cropId == e.cropId)
          .map((s) => s.yieldTPerHa)
          .firstWhere((v) => v != null, orElse: () => null);
      final national = (await prodRepo.nationalTotalForCrop(
        e.cropId,
      ))?.yieldTPerHa;

      out.add(
        YieldBenchmarkRow(
          entry: e,
          farm: f,
          cropId: e.cropId,
          actualYieldT: e.actualYieldT,
          targetYieldTPerHa: target,
          provincialAverageTPerHa: provincial,
          nationalAverageTPerHa: national,
          areaJerib: f.areaJerib,
        ),
      );
    }
  }
  return out;
});
