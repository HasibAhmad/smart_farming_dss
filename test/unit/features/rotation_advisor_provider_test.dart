import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:smart_farming_dss/app/providers.dart';
import 'package:smart_farming_dss/domain/entities/crop.dart';
import 'package:smart_farming_dss/domain/entities/rotation_principle.dart';
import 'package:smart_farming_dss/domain/entities/rotation_rule.dart';
import 'package:smart_farming_dss/domain/repositories/crop_repository.dart';
import 'package:smart_farming_dss/domain/repositories/rotation_repository.dart';
import 'package:smart_farming_dss/features/plan/rotation_advisor/rotation_advisor_providers.dart';

class _FakeCropRepo implements CropRepository {
  _FakeCropRepo(this._byId);
  final Map<int, Crop> _byId;
  @override
  Future<List<Crop>> getAll() async => _byId.values.toList();
  @override
  Future<Crop?> getById(int cropId) async => _byId[cropId];
  @override
  Future<Crop?> resolveByDariName(String name) async => null;
}

class _FakeRotationRepo implements RotationRepository {
  _FakeRotationRepo(this._rules);
  final List<RotationRule> _rules;
  @override
  Future<RotationRule?> rule({
    required int predecessorCropId,
    required int successorCropId,
  }) async {
    for (final r in _rules) {
      if (r.predecessorCropId == predecessorCropId &&
          r.successorCropId == successorCropId) {
        return r;
      }
    }
    return null;
  }

  @override
  Future<List<RotationRule>> successorsOf(int predecessorCropId) async =>
      _rules.where((r) => r.predecessorCropId == predecessorCropId).toList();

  @override
  Future<List<RotationPrinciple>> getAllPrinciples() async => const [];
}

void main() {
  group('rotationRankingsProvider', () {
    test('returns empty list when no previous crop is selected', () async {
      final c = ProviderContainer();
      addTearDown(c.dispose);
      final result = await c.read(rotationRankingsProvider.future);
      expect(result, isEmpty);
    });

    test('orders explicit rules above heuristic neutrals', () async {
      const wheat = Crop(
        id: 1,
        canonicalDari: 'گندم',
        cropFamily: 'Poaceae',
        verifiedByExpert: false,
      );
      const lentil = Crop(
        id: 2,
        canonicalDari: 'عدس',
        cropFamily: 'Fabaceae',
        verifiedByExpert: false,
      );
      const tomato = Crop(
        id: 3,
        canonicalDari: 'بادنجان',
        cropFamily: 'Solanaceae',
        verifiedByExpert: false,
      );
      final c = ProviderContainer(
        overrides: [
          cropRepositoryProvider.overrideWithValue(
            _FakeCropRepo({1: wheat, 2: lentil, 3: tomato}),
          ),
          rotationRepositoryProvider.overrideWithValue(
            _FakeRotationRepo(const [
              RotationRule(
                predecessorCropId: 1,
                successorCropId: 2,
                score: 2,
                reasonKey: 'rotation.legume_then_heavy_feeder',
                citationKey: 'fao_crop_rotation_guidelines',
                requiresExpertReview: false,
              ),
            ]),
          ),
          rotationAdvisorPreviousCropProvider.overrideWith((ref) => 1),
        ],
      );
      addTearDown(c.dispose);

      final result = await c.read(rotationRankingsProvider.future);
      expect(result, hasLength(2));
      expect(result.first.candidate.id, 2);
      expect(result.first.score, 2);
      expect(result.first.fromHeuristic, isFalse);
      expect(result[1].candidate.id, 3);
      expect(result[1].score, 0);
      expect(result[1].fromHeuristic, isTrue);
    });
  });
}
