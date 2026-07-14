import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:smart_farming_dss/domain/entities/climate_zone.dart';

part 'farm.freezed.dart';

/// User-owned farm profile. The active farm drives the Today screen, default
/// fertilizer-planner inputs, and the per-farm notification schedule.
@freezed
abstract class Farm with _$Farm {
  const factory Farm({
    required int id,
    required String name,
    required int provinceId,
    required double areaJerib,
    required int soilTypeId,
    required DateTime createdAt,
    ClimateZone? climateOverride,
    String? notes,
  }) = _Farm;
}
