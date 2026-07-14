import 'package:freezed_annotation/freezed_annotation.dart';

part 'recommendation_warning.freezed.dart';

/// Severity of a recommendation warning. `info` is a neutral note,
/// `caution` should be highlighted, `blocker` indicates the block could
/// not be produced at all (e.g. no agronomic data for the crop).
enum WarningSeverity { info, caution, blocker }

/// A localizable warning attached to a recommendation block.
///
/// `messageKey` is an ARB key resolved by the presentation layer.
/// `args` are positional substitution arguments for the localized string.
@freezed
abstract class RecommendationWarning with _$RecommendationWarning {
  const factory RecommendationWarning({
    required String code,
    required String messageKey,
    required WarningSeverity severity,
    @Default(<String>[]) List<String> args,
  }) = _RecommendationWarning;
}
