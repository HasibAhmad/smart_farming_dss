import 'package:smart_farming_dss/domain/dss/calendar_engine.dart';
import 'package:smart_farming_dss/domain/dss/citation.dart';
import 'package:smart_farming_dss/domain/dss/fertilizer_engine.dart';
import 'package:smart_farming_dss/domain/dss/recommendation.dart';
import 'package:smart_farming_dss/domain/dss/recommendation_warning.dart';
import 'package:smart_farming_dss/domain/dss/rotation_engine.dart';
import 'package:smart_farming_dss/domain/repositories/agronomic_guideline_repository.dart';
import 'package:smart_farming_dss/domain/repositories/calendar_repository.dart';
import 'package:smart_farming_dss/domain/repositories/crop_repository.dart';
import 'package:smart_farming_dss/domain/repositories/production_repository.dart';
import 'package:smart_farming_dss/domain/repositories/rotation_repository.dart';
import 'package:smart_farming_dss/domain/repositories/soil_repository.dart';

/// Composes the four DSS engines plus the provincial-yield join into one
/// [Recommendation] value. The planner UI calls this once per "Generate"
/// click; it never touches Flutter — pure I/O via repositories.
///
/// Phase 9 of CLAUDE.md §10 calls this the orchestration that the Phase 6
/// engines were deliberately written without.
class BuildRecommendation {
  BuildRecommendation({
    required this.cropRepo,
    required this.agronomicRepo,
    required this.calendarRepo,
    required this.rotationRepo,
    required this.soilRepo,
    required this.productionRepo,
  });

  final CropRepository cropRepo;
  final AgronomicGuidelineRepository agronomicRepo;
  final CalendarRepository calendarRepo;
  final RotationRepository rotationRepo;
  final SoilRepository soilRepo;
  final ProductionRepository productionRepo;

  Future<Recommendation> call({
    required RecommendationInputs inputs,
    required String id,
    DateTime? generatedAt,
    String marketSourceYearSolarHijri = '1403',
  }) async {
    final warnings = <RecommendationWarning>[];
    final citations = <Citation>[];

    // --- soil multipliers ------------------------------------------------
    final soilMultipliers = inputs.soilSimpleId == null
        ? const (urea: 1.0, dap: 1.0, organic: 1.0)
        : await soilRepo.getFertilizerMultipliers(inputs.soilSimpleId!);

    // --- provincial yield context ---------------------------------------
    YieldBenchmark? benchmark;
    ProvincialYieldContext? yieldContext;
    if (inputs.provinceId != null) {
      final provinceStats = await productionRepo.forProvince(
        inputs.provinceId!,
      );
      final cropStat = provinceStats
          .where((s) => s.cropId == inputs.cropId)
          .toList();
      final national = await productionRepo.nationalTotalForCrop(inputs.cropId);

      double? p90;
      double? provYield;
      if (cropStat.isNotEmpty) {
        provYield = cropStat.first.yieldTPerHa;
        // Province p90 isn't a per-province series — approximate from the
        // crop's national context. For a single (province × crop) row we
        // treat the provincial average × 1.3 as a soft "above-target"
        // threshold; the engine's caution warning fires above that.
        if (provYield != null) {
          p90 = provYield * 1.3;
        }
      }
      final natYield = national?.yieldTPerHa;
      final target = (provYield ?? natYield) == null
          ? null
          : (provYield ?? natYield)! * inputs.yieldGoal.targetYieldRatio;

      benchmark = YieldBenchmark(
        provincialAverageTPerHa: provYield,
        nationalAverageTPerHa: natYield,
        provincialP90TPerHa: p90,
        targetYieldTPerHa: target,
      );

      if (provYield != null && p90 != null) {
        yieldContext = ProvincialYieldContext(
          provincialAverageTPerHa: provYield,
          provincialP90TPerHa: p90,
          nationalAverageTPerHa: natYield,
        );
      }
    }

    // --- fertilizer engine ----------------------------------------------
    final guideline = await agronomicRepo.getForCrop(inputs.cropId);
    final fertResult = FertilizerEngine.compute(
      guideline: guideline,
      areaJerib: inputs.areaJerib,
      soilMultipliers: soilMultipliers,
      yieldGoal: inputs.yieldGoal,
      yieldContext: yieldContext,
    );
    warnings.addAll(fertResult.warnings);
    citations.addAll(fertResult.citations);

    // --- calendar engine ------------------------------------------------
    final window = await calendarRepo.getForCrop(inputs.cropId);
    final calResult = CalendarEngine.evaluate(
      window: window,
      today: inputs.today,
    );
    warnings.addAll(calResult.warnings);
    citations.addAll(calResult.citations);

    // --- rotation engine (only if previousCrop is provided) -------------
    RotationFeedback? rotation;
    if (inputs.previousCropId != null) {
      final prevCrop = await cropRepo.getById(inputs.previousCropId!);
      final candCrop = await cropRepo.getById(inputs.cropId);
      if (prevCrop != null && candCrop != null) {
        final rule = await rotationRepo.rule(
          predecessorCropId: prevCrop.id,
          successorCropId: candCrop.id,
        );
        final rotResult = RotationEngine.evaluate(
          rule: rule,
          previousCrop: prevCrop,
          candidateCrop: candCrop,
        );
        rotation = rotResult.feedback;
        warnings.addAll(rotResult.warnings);
        citations.addAll(rotResult.citations);
      }
    }

    // --- market context (static text from imports table; presence-only) -
    final market = FertilizerMarket(
      ureaAvailable: true,
      dapAvailable: true,
      sourceYearSolarHijri: marketSourceYearSolarHijri,
    );
    citations.add(const Citation(key: 'mail_imports_1403'));

    return Recommendation(
      id: id,
      generatedAt: generatedAt ?? DateTime.now(),
      inputs: inputs,
      planVersion: kRecommendationPlanVersion,
      fertilizer: fertResult.fertilizer,
      seed: fertResult.seed,
      calendar: calResult.calendar,
      benchmark: benchmark,
      rotation: rotation,
      market: market,
      warnings: warnings,
      citations: _dedupeCitations(citations),
    );
  }

  static List<Citation> _dedupeCitations(List<Citation> input) {
    final seen = <String>{};
    final out = <Citation>[];
    for (final c in input) {
      if (seen.add(c.key)) out.add(c);
    }
    return out;
  }
}
