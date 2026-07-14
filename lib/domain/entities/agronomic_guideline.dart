import 'package:freezed_annotation/freezed_annotation.dart';

part 'agronomic_guideline.freezed.dart';

/// Per-crop seed and fertilizer guidance from the MAIL agronomic table.
/// Quantities are per jerib (1 jerib ≈ 0.2 ha). Some crops have no fertilizer
/// values in the source — those guidelines simply omit the relevant fields.
@freezed
abstract class AgronomicGuideline with _$AgronomicGuideline {
  const factory AgronomicGuideline({
    required int id,
    required int cropId,
    required String citationKey,
    String? sowDateColdRaw,
    String? sowDateWarmRaw,
    double? seedDrillKgMin,
    double? seedDrillKgMax,
    double? seedBroadcastKgMin,
    double? seedBroadcastKgMax,
    double? ureaKgPerJerib,
    double? dapKgPerJerib,
    double? organicTonsPerJerib,
    String? remarks,
  }) = _AgronomicGuideline;
}
