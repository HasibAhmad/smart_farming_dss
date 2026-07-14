// Explicit DateTime args (e.g. DateTime(2026, 5, 1)) are clearer than
// relying on DateTime's silent defaults; suppress the lint for this file.
// ignore_for_file: avoid_redundant_argument_values

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:smart_farming_dss/app/providers.dart';
import 'package:smart_farming_dss/data/db/user_state_database.dart';
import 'package:smart_farming_dss/domain/entities/farm.dart';
import 'package:smart_farming_dss/features/today/active_farm_provider.dart';

ProviderContainer _container(UserStateDatabase db) {
  return ProviderContainer(
    overrides: [userStateDatabaseProvider.overrideWithValue(db)],
  );
}

Future<Farm> _addFarm(
  ProviderContainer c,
  String name, {
  int provinceId = 7,
  int soilTypeId = 2,
  double areaJerib = 5,
}) {
  return c
      .read(farmRepositoryProvider)
      .create(
        Farm(
          id: 0,
          name: name,
          provinceId: provinceId,
          areaJerib: areaJerib,
          soilTypeId: soilTypeId,
          createdAt: DateTime(2026, 5, 1),
        ),
      );
}

void main() {
  late UserStateDatabase db;

  setUp(() {
    db = UserStateDatabase.inMemory();
  });

  tearDown(() async {
    await db.close();
  });

  test('returns null when there are no farms', () async {
    final c = _container(db);
    addTearDown(c.dispose);
    final farm = await c.read(activeFarmProvider.future);
    expect(farm, isNull);
  });

  test('falls back to the first farm when no setting is set', () async {
    final c = _container(db);
    addTearDown(c.dispose);
    final first = await _addFarm(c, 'A');
    await _addFarm(c, 'B');
    c.invalidate(allFarmsProvider);

    final active = await c.read(activeFarmProvider.future);
    expect(active?.id, first.id);
  });

  test('respects active_farm_id from settings', () async {
    final c = _container(db);
    addTearDown(c.dispose);
    await _addFarm(c, 'A');
    final second = await _addFarm(c, 'B');
    c.invalidate(allFarmsProvider);

    await c.read(activeFarmControllerProvider).setActive(second.id);

    final active = await c.read(activeFarmProvider.future);
    expect(active?.id, second.id);
  });

  test('falls back to first farm when stored id no longer exists', () async {
    final c = _container(db);
    addTearDown(c.dispose);
    final first = await _addFarm(c, 'A');
    c.invalidate(allFarmsProvider);

    await c.read(activeFarmControllerProvider).setActive(9999);

    final active = await c.read(activeFarmProvider.future);
    expect(active?.id, first.id);
  });
}
