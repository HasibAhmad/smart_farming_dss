import 'package:freezed_annotation/freezed_annotation.dart';

part 'diary_entry.freezed.dart';

/// A single planting / harvest event the farmer logged for one of their
/// farms. `actualYieldT` is filled in after harvest to enable real
/// yield benchmarking on the Insights screen.
@freezed
abstract class DiaryEntry with _$DiaryEntry {
  const factory DiaryEntry({
    required int id,
    required int farmId,
    required int cropId,
    required DateTime plantedOn,
    DateTime? expectedHarvestOn,
    double? actualYieldT,
    String? notes,
    String? photoPath,
  }) = _DiaryEntry;
}
