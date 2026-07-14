import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:smart_farming_dss/app/providers.dart';
import 'package:smart_farming_dss/core/date/today_provider.dart';
import 'package:smart_farming_dss/core/logging/evaluation_logger.dart';
import 'package:smart_farming_dss/core/logging/evaluation_logger_provider.dart';
import 'package:smart_farming_dss/domain/dss/recommendation.dart';
import 'package:smart_farming_dss/domain/dss/yield_goal.dart';
import 'package:smart_farming_dss/domain/entities/climate_zone.dart';
import 'package:smart_farming_dss/domain/entities/farm.dart';

/// Mutable form state for the fertilizer planner. Lives until the user
/// leaves the screen; the produced [Recommendation] is shown by
/// [PlannerController].
class PlannerForm {
  PlannerForm({
    this.farm,
    this.cropId,
    this.areaJerib,
    this.provinceId,
    this.climateZone,
    this.soilSimpleId,
    this.previousCropId,
    this.yieldGoal = YieldGoal.provincialAverage,
  });

  Farm? farm;
  int? cropId;
  double? areaJerib;
  int? provinceId;
  ClimateZone? climateZone;
  int? soilSimpleId;
  int? previousCropId;
  YieldGoal yieldGoal;

  /// The set of required-field gaps that block plan generation.
  /// Empty = the form is ready to generate. See [isValid] for the
  /// boolean shortcut.
  Set<MissingField> get missing => {
    if (cropId == null) MissingField.crop,
    if (areaJerib == null || (areaJerib ?? 0) <= 0) MissingField.area,
    if (climateZone == null) MissingField.climate,
  };

  /// Backward-compatible boolean derived from [missing]. Prefer
  /// [missing] in new code so callers can surface specific errors
  /// instead of silently disabling the Generate button.
  bool get isValid => missing.isEmpty;

  PlannerForm copy() => PlannerForm(
    farm: farm,
    cropId: cropId,
    areaJerib: areaJerib,
    provinceId: provinceId,
    climateZone: climateZone,
    soilSimpleId: soilSimpleId,
    previousCropId: previousCropId,
    yieldGoal: yieldGoal,
  );
}

/// Required-field categories the Fertilizer Planner enforces. Surfaced
/// to the user as inline error messages above the Generate button so
/// they always know exactly what's missing (Phase 16.3).
enum MissingField { crop, area, climate }

/// Controller for the planner screen — holds the form, runs the
/// `BuildRecommendation` use case, and persists the result via the
/// recommendations repository.
class PlannerController extends Notifier<PlannerState> {
  @override
  PlannerState build() => const PlannerState.editing();

  /// Notifier's default equality check would suppress repeated
  /// `state = const PlannerState.editing()` writes (the const instance
  /// is canonical). We mutate sibling state on the controller (form
  /// fields, validation errors) so always re-notify watchers.
  @override
  bool updateShouldNotify(PlannerState previous, PlannerState next) => true;

  PlannerForm _form = PlannerForm();
  PlannerForm get form => _form;

  /// Validation errors set by the most recent [attemptGenerate] call.
  /// Empty until the user taps Generate with missing fields. Cleared
  /// the next time [update] mutates the form.
  Set<MissingField> _validationErrors = const {};
  Set<MissingField> get validationErrors => _validationErrors;

  void update(void Function(PlannerForm) mutate) {
    mutate(_form);
    // Clear stale errors as soon as the user touches the form.
    if (_validationErrors.isNotEmpty) _validationErrors = const {};
    // Always reset to editing so a typing user can't see a stale
    // result/saving spinner. updateShouldNotify above guarantees the
    // watcher rebuilds even if state was already editing.
    state = const PlannerState.editing();
  }

  /// User-driven entry point for the Generate button. Runs validation
  /// first; if anything required is missing, surfaces specific errors
  /// rather than silently disabling the button.
  Future<void> attemptGenerate() async {
    final missing = _form.missing;
    if (missing.isNotEmpty) {
      _validationErrors = missing;
      // Force a rebuild so the screen picks up the new errors.
      state = const PlannerState.editing();
      return;
    }
    _validationErrors = const {};
    await generate();
  }

  void seedFromFarm(Farm farm, ClimateZone climateZone) {
    _form = PlannerForm(
      farm: farm,
      provinceId: farm.provinceId,
      climateZone: farm.climateOverride ?? climateZone,
      soilSimpleId: farm.soilTypeId,
      areaJerib: farm.areaJerib,
    );
    state = const PlannerState.editing();
  }

  Future<void> generate() async {
    if (!_form.isValid) return;
    state = const PlannerState.generating();
    try {
      final useCase = ref.read(buildRecommendationProvider);
      final today = ref.read(todayProvider);
      final inputs = RecommendationInputs(
        cropId: _form.cropId!,
        areaJerib: _form.areaJerib!,
        climateZone: _form.climateZone!,
        yieldGoal: _form.yieldGoal,
        farmId: _form.farm?.id,
        provinceId: _form.provinceId,
        soilSimpleId: _form.soilSimpleId,
        previousCropId: _form.previousCropId,
        today: today,
      );
      final rec = await useCase.call(
        inputs: inputs,
        id: 'rec_${DateTime.now().microsecondsSinceEpoch}',
      );
      state = PlannerState.result(rec);
      unawaited(
        ref
            .read(evaluationLoggerProvider)
            .log(
              EvaluationEventType.recommendationGenerated,
              payload: {
                'tool': 'fertilizer',
                'crop_id': inputs.cropId,
                'province_id': inputs.provinceId,
                'area_jerib': inputs.areaJerib,
                'soil_simple_id': inputs.soilSimpleId,
                'yield_goal': inputs.yieldGoal.name,
              },
            ),
      );
    } catch (e, st) {
      state = PlannerState.error(e.toString(), st);
    }
  }

  Future<int?> save({required String language}) async {
    final current = state;
    if (current is! _Result) return null;
    state = const PlannerState.saving();
    try {
      final id = await ref
          .read(recommendationsRepositoryProvider)
          .save(current.recommendation, language: language);
      state = PlannerState.result(current.recommendation, savedRowId: id);
      unawaited(
        ref
            .read(evaluationLoggerProvider)
            .log(
              EvaluationEventType.planSaved,
              payload: {'tool': 'fertilizer', 'rec_id': id, 'locale': language},
            ),
      );
      return id;
    } catch (e, st) {
      state = PlannerState.error(e.toString(), st);
      return null;
    }
  }
}

final plannerControllerProvider =
    NotifierProvider<PlannerController, PlannerState>(PlannerController.new);

// ---------------------------------------------------------------------------
// Hand-written sealed state union (keeps codegen surface small).
// ---------------------------------------------------------------------------

sealed class PlannerState {
  const PlannerState();
  const factory PlannerState.editing() = _Editing;
  const factory PlannerState.generating() = _Generating;
  const factory PlannerState.saving() = _Saving;
  const factory PlannerState.result(Recommendation r, {int? savedRowId}) =
      _Result;
  const factory PlannerState.error(String message, StackTrace stack) = _Error;
}

class _Editing extends PlannerState {
  const _Editing();
}

class _Generating extends PlannerState {
  const _Generating();
}

class _Saving extends PlannerState {
  const _Saving();
}

class _Result extends PlannerState {
  const _Result(this.recommendation, {this.savedRowId});
  final Recommendation recommendation;
  final int? savedRowId;
}

class _Error extends PlannerState {
  const _Error(this.message, this.stack);
  final String message;
  final StackTrace stack;
}

// Small re-exports so screens can pattern-match without importing private
// names.
typedef PlannerEditing = _Editing;
typedef PlannerGenerating = _Generating;
typedef PlannerSaving = _Saving;
typedef PlannerResult = _Result;
typedef PlannerError = _Error;
