import 'package:flutter_test/flutter_test.dart';

import 'package:smart_farming_dss/data/db/user_state_database.dart';
import 'package:smart_farming_dss/data/repositories_impl/drift_app_settings_repository.dart';

void main() {
  late UserStateDatabase db;

  setUp(() {
    db = UserStateDatabase.inMemory();
  });

  tearDown(() async {
    await db.close();
  });

  group('DriftAppSettingsRepository', () {
    test('returns null for an unknown key', () async {
      final repo = DriftAppSettingsRepository(db);
      expect(await repo.get('nope'), isNull);
      expect(await repo.getInt('nope'), isNull);
    });

    test('set/get round-trips a string value', () async {
      final repo = DriftAppSettingsRepository(db);
      await repo.set('hello', 'world');
      expect(await repo.get('hello'), 'world');
    });

    test('set replaces the previous value (insertOrReplace)', () async {
      final repo = DriftAppSettingsRepository(db);
      await repo.set('lang', 'fa');
      await repo.set('lang', 'en');
      expect(await repo.get('lang'), 'en');
    });

    test('setInt + getInt round-trips an integer', () async {
      final repo = DriftAppSettingsRepository(db);
      await repo.setInt('active_farm_id', 42);
      expect(await repo.getInt('active_farm_id'), 42);
    });

    test('setInt(null) clears the value (returns null on read)', () async {
      final repo = DriftAppSettingsRepository(db);
      await repo.setInt('active_farm_id', 7);
      await repo.setInt('active_farm_id', null);
      expect(await repo.getInt('active_farm_id'), isNull);
    });
  });
}
