import 'package:smart_farming_dss/domain/entities/rotation_principle.dart';
import 'package:smart_farming_dss/domain/entities/rotation_rule.dart';

abstract class RotationRepository {
  /// Rotation score for one specific (predecessor, successor) pair, or null
  /// if no rule has been encoded.
  Future<RotationRule?> rule({
    required int predecessorCropId,
    required int successorCropId,
  });

  /// All rotation rules where the given crop is the predecessor (used by the
  /// Rotation Advisor to rank candidate successors).
  Future<List<RotationRule>> successorsOf(int predecessorCropId);

  /// All rotation principles, ordered by `id` ascending. The bundled DB
  /// always seeds five principles (CLAUDE.md §3.6) but this method
  /// returns whatever is present so a richer Phase-12 catalog drops in
  /// without code changes.
  Future<List<RotationPrinciple>> getAllPrinciples();
}
