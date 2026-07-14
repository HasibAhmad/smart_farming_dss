import 'package:smart_farming_dss/domain/dss/citation.dart';
import 'package:smart_farming_dss/domain/dss/recommendation.dart';
import 'package:smart_farming_dss/domain/dss/recommendation_warning.dart';
import 'package:smart_farming_dss/domain/entities/crop.dart';
import 'package:smart_farming_dss/domain/entities/rotation_rule.dart';

/// Bundled output of [RotationEngine.evaluate].
class RotationEngineResult {
  const RotationEngineResult({
    required this.feedback,
    required this.warnings,
    required this.citations,
  });

  final RotationFeedback feedback;
  final List<RecommendationWarning> warnings;
  final List<Citation> citations;
}

/// Pairwise rotation scoring with a family-based fallback.
///
/// Scoring keys (mirror the rows seeded in `08_rotation_rules.py`):
///   `rotation.legume_then_heavy_feeder`     +2
///   `rotation.heavy_then_light_feeder`      +1
///   `rotation.deep_then_shallow`            +1
///   `rotation.same_family_back_to_back`     -2
///   `rotation.allelopathy_known`            -1
///   `rotation.heuristic_same_family`        -2  (fallback)
///   `rotation.heuristic_neutral`             0   (fallback)
class RotationEngine {
  const RotationEngine();

  static const String _heuristicCitationKey = 'fao_crop_rotation_guidelines';
  static const String _explicitCitationKey = 'fao_crop_rotation_guidelines';

  static RotationEngineResult evaluate({
    required RotationRule? rule,
    required Crop previousCrop,
    required Crop candidateCrop,
  }) {
    if (rule != null) {
      return RotationEngineResult(
        feedback: RotationFeedback(
          previousCropId: rule.predecessorCropId,
          candidateCropId: rule.successorCropId,
          score: rule.score,
          reasonKey: rule.reasonKey,
          fromHeuristic: false,
        ),
        warnings: rule.requiresExpertReview
            ? const [
                RecommendationWarning(
                  code: 'rotationRequiresExpertReview',
                  messageKey: 'warningRequiresExpertReview',
                  severity: WarningSeverity.info,
                ),
              ]
            : const [],
        citations: [Citation(key: rule.citationKey)],
      );
    }

    // Fallback heuristic — only same-family is penalised; everything else is
    // neutral. The advisor surfaces explicit rules whenever they exist.
    final prevFamily = previousCrop.cropFamily;
    final candFamily = candidateCrop.cropFamily;
    final sameFamily =
        prevFamily != null &&
        candFamily != null &&
        prevFamily.toLowerCase() == candFamily.toLowerCase();

    return RotationEngineResult(
      feedback: RotationFeedback(
        previousCropId: previousCrop.id,
        candidateCropId: candidateCrop.id,
        score: sameFamily ? -2 : 0,
        reasonKey: sameFamily
            ? 'rotation.heuristic_same_family'
            : 'rotation.heuristic_neutral',
        fromHeuristic: true,
      ),
      warnings: const [
        RecommendationWarning(
          code: 'rotationFromHeuristic',
          messageKey: 'warningRotationFromHeuristic',
          severity: WarningSeverity.info,
        ),
      ],
      citations: [
        Citation(
          key: sameFamily ? _explicitCitationKey : _heuristicCitationKey,
        ),
      ],
    );
  }

  /// Convenience for the Rotation Advisor: rank a list of candidates by score
  /// (descending), then by candidate id for determinism.
  static List<RotationEngineResult> rankCandidates({
    required Crop previousCrop,
    required List<Crop> candidates,
    required RotationRule? Function(int candidateCropId) ruleLookup,
  }) {
    final results = <RotationEngineResult>[];
    for (final candidate in candidates) {
      results.add(
        evaluate(
          rule: ruleLookup(candidate.id),
          previousCrop: previousCrop,
          candidateCrop: candidate,
        ),
      );
    }
    results.sort((a, b) {
      final byScore = b.feedback.score.compareTo(a.feedback.score);
      if (byScore != 0) return byScore;
      return a.feedback.candidateCropId.compareTo(b.feedback.candidateCropId);
    });
    return results;
  }
}
