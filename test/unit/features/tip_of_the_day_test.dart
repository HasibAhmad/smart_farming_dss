import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:smart_farming_dss/app/providers.dart';
import 'package:smart_farming_dss/core/date/today_provider.dart';
import 'package:smart_farming_dss/domain/dss/solar_hijri_date.dart';
import 'package:smart_farming_dss/domain/entities/rotation_principle.dart';
import 'package:smart_farming_dss/domain/entities/rotation_rule.dart';
import 'package:smart_farming_dss/domain/repositories/rotation_repository.dart';
import 'package:smart_farming_dss/features/today/today_providers.dart';

class _FakeRotationRepo implements RotationRepository {
  _FakeRotationRepo(this.principles);
  final List<RotationPrinciple> principles;

  @override
  Future<RotationRule?> rule({
    required int predecessorCropId,
    required int successorCropId,
  }) async => null;

  @override
  Future<List<RotationRule>> successorsOf(int predecessorCropId) async => [];

  @override
  Future<List<RotationPrinciple>> getAllPrinciples() async => principles;
}

List<RotationPrinciple> _seedPrinciples() => List.generate(
  5,
  (i) => RotationPrinciple(
    id: i + 1,
    principleKey: 'p${i + 1}',
    descriptionEn: 'principle ${i + 1}',
    score: 1,
    citationKey: 'fao_rotation',
  ),
);

ProviderContainer _at(
  SolarHijriDate today, {
  List<RotationPrinciple>? principles,
}) {
  return ProviderContainer(
    overrides: [
      todayProvider.overrideWithValue(today),
      rotationRepositoryProvider.overrideWithValue(
        _FakeRotationRepo(principles ?? _seedPrinciples()),
      ),
    ],
  );
}

void main() {
  group('tipOfTheDayProvider', () {
    test('rotates daily — different ids on consecutive days', () async {
      final t1 = _at(const SolarHijriDate(year: 1404, month: 3, day: 10));
      addTearDown(t1.dispose);
      final t2 = _at(const SolarHijriDate(year: 1404, month: 3, day: 11));
      addTearDown(t2.dispose);
      final id1 = await t1.read(tipOfTheDayProvider.future);
      final id2 = await t2.read(tipOfTheDayProvider.future);
      expect(id1, isNotNull);
      expect(id2, isNotNull);
      // 5-element pool, dayOfYear differs by 1 → indices differ.
      expect(id1, isNot(equals(id2)));
    });

    test('returns null when the principles table is empty', () async {
      final c = _at(
        const SolarHijriDate(year: 1404, month: 1, day: 1),
        principles: const [],
      );
      addTearDown(c.dispose);
      expect(await c.read(tipOfTheDayProvider.future), isNull);
    });

    test('returns a seeded principle id every day of the year', () async {
      final allowed = _seedPrinciples().map((p) => p.id).toSet();
      for (var month = 1; month <= 12; month++) {
        for (final day in [1, 8, 15, 22, 29]) {
          final c = _at(SolarHijriDate(year: 1404, month: month, day: day));
          addTearDown(c.dispose);
          final id = await c.read(tipOfTheDayProvider.future);
          expect(allowed, contains(id));
        }
      }
    });
  });
}
