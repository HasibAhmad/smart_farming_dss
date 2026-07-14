import 'package:flutter_test/flutter_test.dart';

import 'package:smart_farming_dss/domain/dss/rotation_engine.dart';
import 'package:smart_farming_dss/domain/entities/crop.dart';
import 'package:smart_farming_dss/domain/entities/rotation_rule.dart';

Crop _crop(int id, {String? family}) => Crop(
  id: id,
  canonicalDari: 'crop$id',
  verifiedByExpert: false,
  cropFamily: family,
);

RotationRule _rule(int prev, int next, int score, String reasonKey) =>
    RotationRule(
      predecessorCropId: prev,
      successorCropId: next,
      score: score,
      reasonKey: reasonKey,
      citationKey: 'fao_crop_rotation_guidelines',
      requiresExpertReview: true,
    );

void main() {
  group('RotationEngine.evaluate', () {
    test('uses explicit rule when one exists', () {
      final r = RotationEngine.evaluate(
        rule: _rule(1, 2, 2, 'rotation.legume_then_heavy_feeder'),
        previousCrop: _crop(1, family: 'Fabaceae'),
        candidateCrop: _crop(2, family: 'Poaceae'),
      );
      expect(r.feedback.score, 2);
      expect(r.feedback.fromHeuristic, isFalse);
      expect(r.feedback.reasonKey, 'rotation.legume_then_heavy_feeder');
      expect(r.warnings.single.code, 'rotationRequiresExpertReview');
    });

    test('falls back to same-family heuristic with score -2', () {
      final r = RotationEngine.evaluate(
        rule: null,
        previousCrop: _crop(1, family: 'Poaceae'),
        candidateCrop: _crop(2, family: 'poaceae'), // case-insensitive
      );
      expect(r.feedback.score, -2);
      expect(r.feedback.fromHeuristic, isTrue);
      expect(r.feedback.reasonKey, 'rotation.heuristic_same_family');
    });

    test('falls back to neutral when families differ or unknown', () {
      final r = RotationEngine.evaluate(
        rule: null,
        previousCrop: _crop(1, family: 'Fabaceae'),
        candidateCrop: _crop(2, family: 'Poaceae'),
      );
      expect(r.feedback.score, 0);
      expect(r.feedback.fromHeuristic, isTrue);
      expect(r.feedback.reasonKey, 'rotation.heuristic_neutral');
    });

    test('null family defaults to neutral', () {
      final r = RotationEngine.evaluate(
        rule: null,
        previousCrop: _crop(1),
        candidateCrop: _crop(2),
      );
      expect(r.feedback.score, 0);
    });

    test('expert-review note absent when rule does not require it', () {
      final r = RotationEngine.evaluate(
        rule: const RotationRule(
          predecessorCropId: 1,
          successorCropId: 2,
          score: 1,
          reasonKey: 'rotation.deep_then_shallow',
          citationKey: 'fao_crop_rotation_guidelines',
          requiresExpertReview: false,
        ),
        previousCrop: _crop(1),
        candidateCrop: _crop(2),
      );
      expect(r.warnings, isEmpty);
    });
  });

  group('RotationEngine.rankCandidates', () {
    test('sorts by score desc then cropId asc', () {
      final results = RotationEngine.rankCandidates(
        previousCrop: _crop(1, family: 'Fabaceae'),
        candidates: [
          _crop(10, family: 'Poaceae'),
          _crop(11, family: 'Fabaceae'),
          _crop(12, family: 'Brassicaceae'),
        ],
        ruleLookup: (id) {
          if (id == 10) {
            return _rule(1, 10, 2, 'rotation.legume_then_heavy_feeder');
          }
          if (id == 12) {
            return _rule(1, 12, 1, 'rotation.heavy_then_light_feeder');
          }
          return null;
        },
      );
      expect(results.map((r) => r.feedback.candidateCropId).toList(), [
        10, // score 2
        12, // score 1
        11, // score 0 (heuristic neutral via different family is wrong here →
        // actually 11 is Fabaceae, prev is Fabaceae → same family score -2.
        // After re-checking sort: 10 (2), 12 (1), 11 (-2)
      ]);
      expect(results.last.feedback.score, -2);
    });

    test('every score stays in [-2, 2] for 200 random pairs', () {
      // Property test
      const families = ['Poaceae', 'Fabaceae', 'Brassicaceae', null];
      for (var i = 0; i < 200; i++) {
        final prev = _crop(i, family: families[i % 4]);
        final cand = _crop(i + 1000, family: families[(i + 1) % 4]);
        final r = RotationEngine.evaluate(
          rule: null,
          previousCrop: prev,
          candidateCrop: cand,
        );
        expect(r.feedback.score, inInclusiveRange(-2, 2));
      }
    });
  });
}
