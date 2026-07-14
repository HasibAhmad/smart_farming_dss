import 'package:freezed_annotation/freezed_annotation.dart';

part 'production_stat.freezed.dart';

/// One (province × crop) production datapoint from the MAIL 1403 dataset.
/// `provinceId` is null when `isNationalTotal` is true (the row is the
/// national aggregate).
@freezed
abstract class ProductionStat with _$ProductionStat {
  const factory ProductionStat({
    required int id,
    required int cropId,
    required bool isNationalTotal,
    required String citationKey,
    int? provinceId,
    double? areaHa,
    double? yieldTPerHa,
    double? productionT,
  }) = _ProductionStat;
}
