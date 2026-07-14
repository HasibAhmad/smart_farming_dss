import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:smart_farming_dss/domain/entities/climate_zone.dart';

part 'province.freezed.dart';

@freezed
abstract class Province with _$Province {
  const factory Province({
    required int id,
    required String nameDari,
    required ClimateZone defaultClimateZone,
    required bool requiresExpertReview,
    String? namePashto,
    String? nameEnglish,
    String? faoNaezZone,
    String? soilAtlasZone,
    String? elevationBand,
    String? citationKey,
  }) = _Province;
}
