import 'package:freezed_annotation/freezed_annotation.dart';

part 'rotation_rule.freezed.dart';

/// Pairwise crop-rotation compatibility. `score` is in `[-2, +2]` per the
/// CHECK constraint on `crop_rotation_compat.score`:
///   -2 avoid · -1 caution · 0 neutral · +1 good · +2 excellent
@freezed
abstract class RotationRule with _$RotationRule {
  const factory RotationRule({
    required int predecessorCropId,
    required int successorCropId,
    required int score,
    required String reasonKey,
    required String citationKey,
    required bool requiresExpertReview,
  }) = _RotationRule;
}
