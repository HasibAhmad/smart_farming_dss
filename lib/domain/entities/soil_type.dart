import 'package:freezed_annotation/freezed_annotation.dart';

part 'soil_type.freezed.dart';

/// Simple farmer-facing soil class (Sandy / Loamy / Clay / Silty).
/// The internal FAO mapping lives in a separate table and is not exposed in
/// the simple entity used by the planner UI.
@freezed
abstract class SoilType with _$SoilType {
  const factory SoilType({
    required int id,
    required String nameDari,
    String? namePashto,
    String? nameEnglish,
    String? description,
    String? identificationHint,
    String? faoClassDefault,
  }) = _SoilType;
}
