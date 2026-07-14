import 'dart:convert';

import 'package:smart_farming_dss/domain/dss/calendar_status.dart';
import 'package:smart_farming_dss/domain/dss/citation.dart';
import 'package:smart_farming_dss/domain/dss/recommendation.dart';
import 'package:smart_farming_dss/domain/dss/recommendation_warning.dart';
import 'package:smart_farming_dss/domain/dss/solar_hijri_date.dart';
import 'package:smart_farming_dss/domain/dss/yield_goal.dart';
import 'package:smart_farming_dss/domain/entities/calendar_window.dart';
import 'package:smart_farming_dss/domain/entities/climate_zone.dart';

/// Manual JSON codec for [Recommendation]. Lives in `data/` so the domain
/// layer stays free of `json_serializable` codegen.
///
/// Versioning: every encoded payload carries `planVersion`
/// (`kRecommendationPlanVersion`). Bump the constant whenever this codec
/// drops or renames a field, and add a backwards-compatible decode branch
/// here for the old shape.
class RecommendationCodec {
  const RecommendationCodec();

  static String encode(Recommendation r) => jsonEncode(toJson(r));

  static Recommendation decode(String json) =>
      fromJson(jsonDecode(json) as Map<String, dynamic>);

  // --- toJson ------------------------------------------------------------

  static Map<String, dynamic> toJson(Recommendation r) => {
    'id': r.id,
    'generatedAt': r.generatedAt.toIso8601String(),
    'planVersion': r.planVersion,
    'inputs': _inputsToJson(r.inputs),
    if (r.fertilizer != null) 'fertilizer': _fertToJson(r.fertilizer!),
    if (r.seed != null) 'seed': _seedToJson(r.seed!),
    if (r.calendar != null) 'calendar': _calendarToJson(r.calendar!),
    if (r.benchmark != null) 'benchmark': _benchToJson(r.benchmark!),
    if (r.rotation != null) 'rotation': _rotToJson(r.rotation!),
    if (r.market != null) 'market': _marketToJson(r.market!),
    'warnings': r.warnings.map(_warningToJson).toList(),
    'citations': r.citations.map(_citationToJson).toList(),
  };

  static Map<String, dynamic> _inputsToJson(RecommendationInputs i) => {
    'cropId': i.cropId,
    'areaJerib': i.areaJerib,
    'climateZone': i.climateZone.dbValue,
    'yieldGoal': i.yieldGoal.name,
    if (i.farmId != null) 'farmId': i.farmId,
    if (i.provinceId != null) 'provinceId': i.provinceId,
    if (i.soilSimpleId != null) 'soilSimpleId': i.soilSimpleId,
    if (i.previousCropId != null) 'previousCropId': i.previousCropId,
    if (i.today != null) 'today': _shDateToJson(i.today!),
  };

  static Map<String, dynamic> _shDateToJson(SolarHijriDate d) => {
    'year': d.year,
    'month': d.month,
    'day': d.day,
  };

  static Map<String, dynamic> _fertToJson(FertilizerBlock f) => {
    'areaJerib': f.areaJerib,
    if (f.ureaKgPerJerib != null) 'ureaKgPerJerib': f.ureaKgPerJerib,
    if (f.dapKgPerJerib != null) 'dapKgPerJerib': f.dapKgPerJerib,
    if (f.organicTonsPerJerib != null)
      'organicTonsPerJerib': f.organicTonsPerJerib,
    if (f.ureaKgTotal != null) 'ureaKgTotal': f.ureaKgTotal,
    if (f.dapKgTotal != null) 'dapKgTotal': f.dapKgTotal,
    if (f.organicTonsTotal != null) 'organicTonsTotal': f.organicTonsTotal,
  };

  static Map<String, dynamic> _seedToJson(SeedBlock s) => {
    'areaJerib': s.areaJerib,
    if (s.drillKgPerJeribMin != null)
      'drillKgPerJeribMin': s.drillKgPerJeribMin,
    if (s.drillKgPerJeribMax != null)
      'drillKgPerJeribMax': s.drillKgPerJeribMax,
    if (s.broadcastKgPerJeribMin != null)
      'broadcastKgPerJeribMin': s.broadcastKgPerJeribMin,
    if (s.broadcastKgPerJeribMax != null)
      'broadcastKgPerJeribMax': s.broadcastKgPerJeribMax,
    if (s.drillKgTotalMin != null) 'drillKgTotalMin': s.drillKgTotalMin,
    if (s.drillKgTotalMax != null) 'drillKgTotalMax': s.drillKgTotalMax,
    if (s.broadcastKgTotalMin != null)
      'broadcastKgTotalMin': s.broadcastKgTotalMin,
    if (s.broadcastKgTotalMax != null)
      'broadcastKgTotalMax': s.broadcastKgTotalMax,
  };

  static Map<String, dynamic> _calendarToJson(CalendarBlock c) => {
    'status': c.status.name,
    if (c.source != null) 'source': _windowToJson(c.source!),
    if (c.daysUntilSowOpens != null) 'daysUntilSowOpens': c.daysUntilSowOpens,
    if (c.daysUntilSowCloses != null)
      'daysUntilSowCloses': c.daysUntilSowCloses,
    if (c.daysUntilHarvestStart != null)
      'daysUntilHarvestStart': c.daysUntilHarvestStart,
  };

  static Map<String, dynamic> _windowToJson(CalendarWindow w) => {
    'id': w.id,
    'cropId': w.cropId,
    'hasCompleteData': w.hasCompleteData,
    'citationKey': w.citationKey,
    if (w.sowStart != null) 'sowStart': _pointToJson(w.sowStart!),
    if (w.sowEnd != null) 'sowEnd': _pointToJson(w.sowEnd!),
    if (w.harvestStart != null) 'harvestStart': _pointToJson(w.harvestStart!),
    if (w.harvestEnd != null) 'harvestEnd': _pointToJson(w.harvestEnd!),
  };

  static Map<String, dynamic> _pointToJson(CalendarPoint p) => {
    'week': p.week,
    'month': p.month,
  };

  static Map<String, dynamic> _benchToJson(YieldBenchmark b) => {
    if (b.provincialAverageTPerHa != null)
      'provincialAverageTPerHa': b.provincialAverageTPerHa,
    if (b.nationalAverageTPerHa != null)
      'nationalAverageTPerHa': b.nationalAverageTPerHa,
    if (b.provincialP90TPerHa != null)
      'provincialP90TPerHa': b.provincialP90TPerHa,
    if (b.targetYieldTPerHa != null) 'targetYieldTPerHa': b.targetYieldTPerHa,
  };

  static Map<String, dynamic> _rotToJson(RotationFeedback r) => {
    'previousCropId': r.previousCropId,
    'candidateCropId': r.candidateCropId,
    'score': r.score,
    'reasonKey': r.reasonKey,
    'fromHeuristic': r.fromHeuristic,
  };

  static Map<String, dynamic> _marketToJson(FertilizerMarket m) => {
    'ureaAvailable': m.ureaAvailable,
    'dapAvailable': m.dapAvailable,
    'sourceYearSolarHijri': m.sourceYearSolarHijri,
  };

  static Map<String, dynamic> _warningToJson(RecommendationWarning w) => {
    'code': w.code,
    'messageKey': w.messageKey,
    'severity': w.severity.name,
    'args': w.args,
  };

  static Map<String, dynamic> _citationToJson(Citation c) => {
    'key': c.key,
    if (c.label != null) 'label': c.label,
    if (c.url != null) 'url': c.url,
  };

  // --- fromJson ----------------------------------------------------------

  static Recommendation fromJson(Map<String, dynamic> j) => Recommendation(
    id: j['id'] as String,
    generatedAt: DateTime.parse(j['generatedAt'] as String),
    planVersion: j['planVersion'] as int,
    inputs: _inputsFromJson(j['inputs'] as Map<String, dynamic>),
    fertilizer: j['fertilizer'] == null
        ? null
        : _fertFromJson(j['fertilizer'] as Map<String, dynamic>),
    seed: j['seed'] == null
        ? null
        : _seedFromJson(j['seed'] as Map<String, dynamic>),
    calendar: j['calendar'] == null
        ? null
        : _calendarFromJson(j['calendar'] as Map<String, dynamic>),
    benchmark: j['benchmark'] == null
        ? null
        : _benchFromJson(j['benchmark'] as Map<String, dynamic>),
    rotation: j['rotation'] == null
        ? null
        : _rotFromJson(j['rotation'] as Map<String, dynamic>),
    market: j['market'] == null
        ? null
        : _marketFromJson(j['market'] as Map<String, dynamic>),
    warnings: ((j['warnings'] as List?) ?? const [])
        .cast<Map<String, dynamic>>()
        .map(_warningFromJson)
        .toList(),
    citations: ((j['citations'] as List?) ?? const [])
        .cast<Map<String, dynamic>>()
        .map(_citationFromJson)
        .toList(),
  );

  static RecommendationInputs _inputsFromJson(Map<String, dynamic> j) {
    return RecommendationInputs(
      cropId: j['cropId'] as int,
      areaJerib: (j['areaJerib'] as num).toDouble(),
      climateZone: ClimateZone.fromDb(j['climateZone'] as String),
      yieldGoal: YieldGoal.values.firstWhere((e) => e.name == j['yieldGoal']),
      farmId: j['farmId'] as int?,
      provinceId: j['provinceId'] as int?,
      soilSimpleId: j['soilSimpleId'] as int?,
      previousCropId: j['previousCropId'] as int?,
      today: j['today'] == null
          ? null
          : _shDateFromJson(j['today'] as Map<String, dynamic>),
    );
  }

  static SolarHijriDate _shDateFromJson(Map<String, dynamic> j) =>
      SolarHijriDate(
        year: j['year'] as int,
        month: j['month'] as int,
        day: j['day'] as int,
      );

  static double? _d(dynamic v) => v == null ? null : (v as num).toDouble();

  static FertilizerBlock _fertFromJson(Map<String, dynamic> j) =>
      FertilizerBlock(
        areaJerib: (j['areaJerib'] as num).toDouble(),
        ureaKgPerJerib: _d(j['ureaKgPerJerib']),
        dapKgPerJerib: _d(j['dapKgPerJerib']),
        organicTonsPerJerib: _d(j['organicTonsPerJerib']),
        ureaKgTotal: _d(j['ureaKgTotal']),
        dapKgTotal: _d(j['dapKgTotal']),
        organicTonsTotal: _d(j['organicTonsTotal']),
      );

  static SeedBlock _seedFromJson(Map<String, dynamic> j) => SeedBlock(
    areaJerib: (j['areaJerib'] as num).toDouble(),
    drillKgPerJeribMin: _d(j['drillKgPerJeribMin']),
    drillKgPerJeribMax: _d(j['drillKgPerJeribMax']),
    broadcastKgPerJeribMin: _d(j['broadcastKgPerJeribMin']),
    broadcastKgPerJeribMax: _d(j['broadcastKgPerJeribMax']),
    drillKgTotalMin: _d(j['drillKgTotalMin']),
    drillKgTotalMax: _d(j['drillKgTotalMax']),
    broadcastKgTotalMin: _d(j['broadcastKgTotalMin']),
    broadcastKgTotalMax: _d(j['broadcastKgTotalMax']),
  );

  static CalendarBlock _calendarFromJson(Map<String, dynamic> j) =>
      CalendarBlock(
        status: CalendarStatus.values.firstWhere((e) => e.name == j['status']),
        source: j['source'] == null
            ? null
            : _windowFromJson(j['source'] as Map<String, dynamic>),
        daysUntilSowOpens: j['daysUntilSowOpens'] as int?,
        daysUntilSowCloses: j['daysUntilSowCloses'] as int?,
        daysUntilHarvestStart: j['daysUntilHarvestStart'] as int?,
      );

  static CalendarWindow _windowFromJson(Map<String, dynamic> j) =>
      CalendarWindow(
        id: j['id'] as int,
        cropId: j['cropId'] as int,
        hasCompleteData: j['hasCompleteData'] as bool,
        citationKey: j['citationKey'] as String,
        sowStart: j['sowStart'] == null
            ? null
            : _pointFromJson(j['sowStart'] as Map<String, dynamic>),
        sowEnd: j['sowEnd'] == null
            ? null
            : _pointFromJson(j['sowEnd'] as Map<String, dynamic>),
        harvestStart: j['harvestStart'] == null
            ? null
            : _pointFromJson(j['harvestStart'] as Map<String, dynamic>),
        harvestEnd: j['harvestEnd'] == null
            ? null
            : _pointFromJson(j['harvestEnd'] as Map<String, dynamic>),
      );

  static CalendarPoint _pointFromJson(Map<String, dynamic> j) =>
      CalendarPoint(week: j['week'] as int, month: j['month'] as int);

  static YieldBenchmark _benchFromJson(Map<String, dynamic> j) {
    return YieldBenchmark(
      provincialAverageTPerHa: _d(j['provincialAverageTPerHa']),
      nationalAverageTPerHa: _d(j['nationalAverageTPerHa']),
      provincialP90TPerHa: _d(j['provincialP90TPerHa']),
      targetYieldTPerHa: _d(j['targetYieldTPerHa']),
    );
  }

  static RotationFeedback _rotFromJson(Map<String, dynamic> j) =>
      RotationFeedback(
        previousCropId: j['previousCropId'] as int,
        candidateCropId: j['candidateCropId'] as int,
        score: j['score'] as int,
        reasonKey: j['reasonKey'] as String,
        fromHeuristic: j['fromHeuristic'] as bool,
      );

  static FertilizerMarket _marketFromJson(Map<String, dynamic> j) =>
      FertilizerMarket(
        ureaAvailable: j['ureaAvailable'] as bool,
        dapAvailable: j['dapAvailable'] as bool,
        sourceYearSolarHijri: j['sourceYearSolarHijri'] as String,
      );

  static RecommendationWarning _warningFromJson(Map<String, dynamic> j) =>
      RecommendationWarning(
        code: j['code'] as String,
        messageKey: j['messageKey'] as String,
        severity: WarningSeverity.values.firstWhere(
          (e) => e.name == j['severity'],
        ),
        args: ((j['args'] as List?) ?? const []).cast<String>(),
      );

  static Citation _citationFromJson(Map<String, dynamic> j) => Citation(
    key: j['key'] as String,
    label: j['label'] as String?,
    url: j['url'] as String?,
  );
}
