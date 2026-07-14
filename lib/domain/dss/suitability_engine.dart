import 'package:smart_farming_dss/domain/dss/citation.dart';
import 'package:smart_farming_dss/domain/dss/recommendation.dart';
import 'package:smart_farming_dss/domain/dss/recommendation_warning.dart';
import 'package:smart_farming_dss/domain/dss/suitability_tier.dart';
import 'package:smart_farming_dss/domain/entities/production_stat.dart';

/// Bundled output of [SuitabilityEngine.rankProvince].
class SuitabilityEngineResult {
  const SuitabilityEngineResult({
    required this.rankings,
    required this.warnings,
    required this.citations,
  });

  final List<SuitabilityRanking> rankings;
  final List<RecommendationWarning> warnings;
  final List<Citation> citations;
}

/// Tiers crops by how well-suited they are for a given province (CLAUDE.md
/// §4.2.4 / §5.5).
///
/// Tier rules:
///   excellent      — crop is in the province's top quartile by production
///                    AND provincial yield ≥ national average yield
///   good           — crop has ≥ 1% of the province's total production
///   possible       — crop is present (production > 0) but < 1%
///   notRecommended — no production recorded in the province
class SuitabilityEngine {
  const SuitabilityEngine();

  static const double _goodShareThreshold = 0.01; // 1% of provincial output

  /// Rank every crop with a production stat in [provinceProductionStats].
  /// Pass [nationalYields] (cropId → t/ha) to enable the yield-ratio test for
  /// the `excellent` tier; if absent, the yield gate is treated as passing.
  static SuitabilityEngineResult rankProvince({
    required List<ProductionStat> provinceProductionStats,
    Map<int, double>? nationalYields,
    String productionCitationKey = 'mail_production_area_1403',
  }) {
    if (provinceProductionStats.isEmpty) {
      return SuitabilityEngineResult(
        rankings: const [],
        warnings: const [
          RecommendationWarning(
            code: 'noProductionData',
            messageKey: 'warningNoProductionData',
            severity: WarningSeverity.info,
          ),
        ],
        citations: [Citation(key: productionCitationKey)],
      );
    }

    final positives = provinceProductionStats
        .where((s) => (s.productionT ?? 0) > 0)
        .toList();

    final totalProduction = positives.fold<double>(
      0,
      (acc, s) => acc + (s.productionT ?? 0),
    );

    // Quartile threshold by production_t. The "top 25%" is any crop whose
    // production is at or above the 75th-percentile production value.
    final productions =
        positives.map((s) => s.productionT ?? 0).toList(growable: false)
          ..sort();
    final p75Production = productions.isEmpty
        ? 0.0
        : _percentile(productions, 0.75);

    final rankings = <SuitabilityRanking>[];

    for (final stat in provinceProductionStats) {
      final production = stat.productionT ?? 0;
      final share = totalProduction == 0 ? 0.0 : production / totalProduction;
      final provincialYield = stat.yieldTPerHa;
      final nationalYield = nationalYields?[stat.cropId];

      SuitabilityTier tier;
      if (production <= 0) {
        tier = SuitabilityTier.notRecommended;
      } else if (production >= p75Production &&
          (nationalYield == null || (provincialYield ?? 0) >= nationalYield)) {
        tier = SuitabilityTier.excellent;
      } else if (share >= _goodShareThreshold) {
        tier = SuitabilityTier.good;
      } else {
        tier = SuitabilityTier.possible;
      }

      rankings.add(
        SuitabilityRanking(
          cropId: stat.cropId,
          tier: tier,
          provincialShare: share,
          provincialYieldTPerHa: provincialYield,
          nationalYieldTPerHa: nationalYield,
        ),
      );
    }

    // Excellent first, then by share desc, then by cropId for determinism.
    rankings.sort((a, b) {
      final tierOrder = a.tier.index.compareTo(b.tier.index);
      if (tierOrder != 0) return tierOrder;
      final byShare = b.provincialShare.compareTo(a.provincialShare);
      if (byShare != 0) return byShare;
      return a.cropId.compareTo(b.cropId);
    });

    return SuitabilityEngineResult(
      rankings: rankings,
      warnings: const [],
      citations: [Citation(key: productionCitationKey)],
    );
  }

  /// Linear-interpolation percentile on a pre-sorted ascending list.
  static double _percentile(List<double> sortedAsc, double p) {
    if (sortedAsc.isEmpty) return 0;
    if (sortedAsc.length == 1) return sortedAsc.first;
    final rank = p * (sortedAsc.length - 1);
    final lower = rank.floor();
    final upper = rank.ceil();
    if (lower == upper) return sortedAsc[lower];
    final weight = rank - lower;
    return sortedAsc[lower] * (1 - weight) + sortedAsc[upper] * weight;
  }
}
