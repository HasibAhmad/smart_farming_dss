import 'package:smart_farming_dss/domain/dss/citation.dart';
import 'package:smart_farming_dss/domain/dss/recommendation.dart';
import 'package:smart_farming_dss/domain/dss/recommendation_warning.dart';
import 'package:smart_farming_dss/domain/dss/yield_goal.dart';
import 'package:smart_farming_dss/domain/entities/agronomic_guideline.dart';

/// Per-soil multipliers (`urea`, `dap`, `organic`) loaded from the
/// `soil_fertilizer_adjustments` table by `SoilRepository`.
typedef SoilFertilizerMultipliers = ({double urea, double dap, double organic});

/// Provincial yield context for the planner's province + crop. Used by the
/// fertilizer engine to emit a "yield goal exceeds 90th-percentile yield"
/// warning. Pass `null` if the data is unavailable — the warning is then
/// silently skipped.
class ProvincialYieldContext {
  const ProvincialYieldContext({
    required this.provincialAverageTPerHa,
    required this.provincialP90TPerHa,
    this.nationalAverageTPerHa,
  });

  final double provincialAverageTPerHa;
  final double provincialP90TPerHa;
  final double? nationalAverageTPerHa;
}

/// Bundled output of [FertilizerEngine.compute]. The fertilizer table also
/// carries seed-rate columns, so the engine emits a [SeedBlock] alongside
/// the [FertilizerBlock].
class FertilizerEngineResult {
  const FertilizerEngineResult({
    required this.fertilizer,
    required this.seed,
    required this.warnings,
    required this.citations,
  });

  final FertilizerBlock? fertilizer;
  final SeedBlock? seed;
  final List<RecommendationWarning> warnings;
  final List<Citation> citations;
}

/// Pure functions that turn agronomic-table rows + planner inputs into
/// per-jerib and total fertilizer + seed quantities.
///
/// Algorithm (CLAUDE.md §5.2, with seed-rate added):
///   1. Look up the per-jerib base dosage in [AgronomicGuideline].
///   2. If the guideline is null OR all fertilizer columns are null, emit a
///      `noAgronomicData` blocker warning and skip the fertilizer block.
///   3. Multiply per-jerib by the soil multiplier.
///   4. Multiply by `(1 + yieldGoal.fertilizerModifier)`.
///   5. Scale to area in jerib for the totals.
///   6. If `yieldContext` is provided and `yieldGoal.targetYieldRatio *
///      provincialAverageTPerHa > provincialP90TPerHa`, emit an
///      `aboveProvincialP90` caution warning.
class FertilizerEngine {
  const FertilizerEngine();

  /// Worked example (Wheat, 5 jerib, loamy soil, +20% goal):
  ///   base urea  = 50 kg/jerib  · soil ×1.0 · goal ×1.10 = 55 kg/jerib
  ///   total urea = 55 × 5 = 275 kg
  ///   base dap   = 30 kg/jerib  · ×1.0 · ×1.10 = 33 kg/jerib (165 kg total)
  ///   base org   = 1.6 t/jerib  · ×1.0 · ×1.10 = 1.76 t/jerib (8.8 t total)
  static FertilizerEngineResult compute({
    required AgronomicGuideline? guideline,
    required double areaJerib,
    required SoilFertilizerMultipliers soilMultipliers,
    required YieldGoal yieldGoal,
    ProvincialYieldContext? yieldContext,
    String agronomicCitationKey = 'mail_agronomic_1403',
    String soilCitationKey = 'fao_soil_atlas_2020',
  }) {
    if (areaJerib < 0) {
      throw ArgumentError.value(areaJerib, 'areaJerib', 'must be ≥ 0');
    }

    final warnings = <RecommendationWarning>[];
    final citations = <Citation>[];

    if (guideline == null ||
        (guideline.ureaKgPerJerib == null &&
            guideline.dapKgPerJerib == null &&
            guideline.organicTonsPerJerib == null &&
            guideline.seedDrillKgMin == null &&
            guideline.seedBroadcastKgMin == null)) {
      warnings.add(
        const RecommendationWarning(
          code: 'noAgronomicData',
          messageKey: 'warningNoAgronomicData',
          severity: WarningSeverity.blocker,
        ),
      );
      return FertilizerEngineResult(
        fertilizer: null,
        seed: null,
        warnings: warnings,
        citations: citations,
      );
    }

    final goalFactor = 1 + yieldGoal.fertilizerModifier;

    double? scaledPerJerib(double? base, double soilMult) =>
        base == null ? null : base * soilMult * goalFactor;

    double? scaledTotal(double? perJerib) =>
        perJerib == null ? null : perJerib * areaJerib;

    final ureaPerJerib = scaledPerJerib(
      guideline.ureaKgPerJerib,
      soilMultipliers.urea,
    );
    final dapPerJerib = scaledPerJerib(
      guideline.dapKgPerJerib,
      soilMultipliers.dap,
    );
    final orgPerJerib = scaledPerJerib(
      guideline.organicTonsPerJerib,
      soilMultipliers.organic,
    );

    final hasFertilizerData =
        ureaPerJerib != null || dapPerJerib != null || orgPerJerib != null;

    final fertilizerBlock = hasFertilizerData
        ? FertilizerBlock(
            areaJerib: areaJerib,
            ureaKgPerJerib: ureaPerJerib,
            dapKgPerJerib: dapPerJerib,
            organicTonsPerJerib: orgPerJerib,
            ureaKgTotal: scaledTotal(ureaPerJerib),
            dapKgTotal: scaledTotal(dapPerJerib),
            organicTonsTotal: scaledTotal(orgPerJerib),
          )
        : null;

    final hasSeedData =
        guideline.seedDrillKgMin != null ||
        guideline.seedDrillKgMax != null ||
        guideline.seedBroadcastKgMin != null ||
        guideline.seedBroadcastKgMax != null;

    final seedBlock = hasSeedData
        ? SeedBlock(
            areaJerib: areaJerib,
            drillKgPerJeribMin: guideline.seedDrillKgMin,
            drillKgPerJeribMax: guideline.seedDrillKgMax,
            broadcastKgPerJeribMin: guideline.seedBroadcastKgMin,
            broadcastKgPerJeribMax: guideline.seedBroadcastKgMax,
            drillKgTotalMin: scaledTotal(guideline.seedDrillKgMin),
            drillKgTotalMax: scaledTotal(guideline.seedDrillKgMax),
            broadcastKgTotalMin: scaledTotal(guideline.seedBroadcastKgMin),
            broadcastKgTotalMax: scaledTotal(guideline.seedBroadcastKgMax),
          )
        : null;

    if (fertilizerBlock != null) {
      citations.add(Citation(key: agronomicCitationKey));
      if (soilMultipliers.urea != 1.0 ||
          soilMultipliers.dap != 1.0 ||
          soilMultipliers.organic != 1.0) {
        citations.add(Citation(key: soilCitationKey));
      }
    } else if (seedBlock != null) {
      citations.add(Citation(key: agronomicCitationKey));
    }

    if (yieldContext != null) {
      final target =
          yieldContext.provincialAverageTPerHa * yieldGoal.targetYieldRatio;
      if (target > yieldContext.provincialP90TPerHa) {
        warnings.add(
          RecommendationWarning(
            code: 'aboveProvincialP90',
            messageKey: 'warningAboveProvincialP90',
            severity: WarningSeverity.caution,
            args: <String>[
              target.toStringAsFixed(2),
              yieldContext.provincialP90TPerHa.toStringAsFixed(2),
            ],
          ),
        );
      }
    }

    return FertilizerEngineResult(
      fertilizer: fertilizerBlock,
      seed: seedBlock,
      warnings: warnings,
      citations: citations,
    );
  }
}
