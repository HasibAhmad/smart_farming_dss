import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:smart_farming_dss/domain/dss/calendar_status.dart';
import 'package:smart_farming_dss/domain/dss/citation.dart';
import 'package:smart_farming_dss/domain/dss/recommendation_warning.dart';
import 'package:smart_farming_dss/domain/dss/solar_hijri_date.dart';
import 'package:smart_farming_dss/domain/dss/suitability_tier.dart';
import 'package:smart_farming_dss/domain/dss/yield_goal.dart';
import 'package:smart_farming_dss/domain/entities/calendar_window.dart';
import 'package:smart_farming_dss/domain/entities/climate_zone.dart';

part 'recommendation.freezed.dart';

/// Schema version of the saved-recommendation payload. Bump on any breaking
/// change to the JSON snapshot stored in `recommendations.payload_json`.
const int kRecommendationPlanVersion = 1;

/// Inputs captured from the planner UI. Stored verbatim with each saved plan
/// so re-renders are stable even if the underlying data changes.
@freezed
abstract class RecommendationInputs with _$RecommendationInputs {
  const factory RecommendationInputs({
    required int cropId,
    required double areaJerib,
    required ClimateZone climateZone,
    required YieldGoal yieldGoal,
    int? farmId,
    int? provinceId,
    int? soilSimpleId,
    int? previousCropId,
    SolarHijriDate? today,
  }) = _RecommendationInputs;
}

/// Per-jerib and total fertilizer dosage. `null` quantities mean the source
/// data did not specify a value for that fertilizer.
@freezed
abstract class FertilizerBlock with _$FertilizerBlock {
  const factory FertilizerBlock({
    required double areaJerib,
    double? ureaKgPerJerib,
    double? dapKgPerJerib,
    double? organicTonsPerJerib,
    double? ureaKgTotal,
    double? dapKgTotal,
    double? organicTonsTotal,
  }) = _FertilizerBlock;
}

/// Seed-rate guidance per the agronomic table. Values come as min/max ranges
/// in kg per jerib; totals are scaled to the planner's area.
@freezed
abstract class SeedBlock with _$SeedBlock {
  const factory SeedBlock({
    required double areaJerib,
    double? drillKgPerJeribMin,
    double? drillKgPerJeribMax,
    double? broadcastKgPerJeribMin,
    double? broadcastKgPerJeribMax,
    double? drillKgTotalMin,
    double? drillKgTotalMax,
    double? broadcastKgTotalMin,
    double? broadcastKgTotalMax,
  }) = _SeedBlock;
}

/// Calendar engine output. `daysUntilSowOpens` is positive when the window
/// is in the future, negative when it has already opened, null when the data
/// is incomplete or `today` was not provided.
@freezed
abstract class CalendarBlock with _$CalendarBlock {
  const factory CalendarBlock({
    required CalendarStatus status,
    CalendarWindow? source,
    int? daysUntilSowOpens,
    int? daysUntilSowCloses,
    int? daysUntilHarvestStart,
  }) = _CalendarBlock;
}

/// Yield benchmark for the crop in the planner's province.
@freezed
abstract class YieldBenchmark with _$YieldBenchmark {
  const factory YieldBenchmark({
    double? provincialAverageTPerHa,
    double? nationalAverageTPerHa,
    double? provincialP90TPerHa,
    double? targetYieldTPerHa,
  }) = _YieldBenchmark;
}

/// Rotation engine feedback. `score` is in [-2, +2]; `fromHeuristic` is true
/// when the engine fell back to family-based reasoning because no explicit
/// rule was found in `crop_rotation_compat`.
@freezed
abstract class RotationFeedback with _$RotationFeedback {
  const factory RotationFeedback({
    required int previousCropId,
    required int candidateCropId,
    required int score,
    required String reasonKey,
    required bool fromHeuristic,
  }) = _RotationFeedback;
}

/// Provincial-suitability ranking entry produced by the suitability engine.
@freezed
abstract class SuitabilityRanking with _$SuitabilityRanking {
  const factory SuitabilityRanking({
    required int cropId,
    required SuitabilityTier tier,
    required double provincialShare,
    double? provincialYieldTPerHa,
    double? nationalYieldTPerHa,
  }) = _SuitabilityRanking;
}

/// Static market context shown next to the fertilizer block, sourced from
/// the 1403 chemical-fertilizer-imports table.
@freezed
abstract class FertilizerMarket with _$FertilizerMarket {
  const factory FertilizerMarket({
    required bool ureaAvailable,
    required bool dapAvailable,
    required String sourceYearSolarHijri,
  }) = _FertilizerMarket;
}

/// Unified recommendation snapshot. Persisted as JSON in
/// `recommendations.payload_json` so future schema changes don't break old
/// saved plans.
@freezed
abstract class Recommendation with _$Recommendation {
  const factory Recommendation({
    required String id,
    required DateTime generatedAt,
    required RecommendationInputs inputs,
    required int planVersion,
    FertilizerBlock? fertilizer,
    SeedBlock? seed,
    CalendarBlock? calendar,
    YieldBenchmark? benchmark,
    RotationFeedback? rotation,
    FertilizerMarket? market,
    @Default(<RecommendationWarning>[]) List<RecommendationWarning> warnings,
    @Default(<Citation>[]) List<Citation> citations,
  }) = _Recommendation;
}
