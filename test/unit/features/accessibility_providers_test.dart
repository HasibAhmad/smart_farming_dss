// Explicit DateTime args (e.g. DateTime(2026, 1, 1)) are clearer than
// relying on DateTime's silent defaults; suppress the lint for this file.
// ignore_for_file: avoid_redundant_argument_values

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:smart_farming_dss/app/providers.dart';
import 'package:smart_farming_dss/data/db/user_state_database.dart';
import 'package:smart_farming_dss/data/repositories_impl/drift_app_settings_repository.dart';
import 'package:smart_farming_dss/features/settings/accessibility_providers.dart';

void main() {
  group('Accessibility providers', () {
    late UserStateDatabase db;
    late ProviderContainer container;

    setUp(() {
      db = UserStateDatabase.inMemory();
      container = ProviderContainer(
        overrides: [
          appSettingsRepositoryProvider.overrideWithValue(
            DriftAppSettingsRepository(db),
          ),
        ],
      );
    });
    tearDown(() async {
      container.dispose();
      await db.close();
    });

    test('themeMode persists across reads', () async {
      // Initial value is system.
      final initial = await container.read(themeModeProvider.future);
      expect(initial, ThemeMode.system);

      // Set to dark.
      await container.read(themeModeProvider.notifier).set(ThemeMode.dark);
      expect(container.read(themeModeProvider).value, ThemeMode.dark);

      // A fresh container reading from the same DB sees the persisted value.
      final container2 = ProviderContainer(
        overrides: [
          appSettingsRepositoryProvider.overrideWithValue(
            DriftAppSettingsRepository(db),
          ),
        ],
      );
      addTearDown(container2.dispose);
      final reread = await container2.read(themeModeProvider.future);
      expect(reread, ThemeMode.dark);
    });

    test('textScale only accepts the three documented options', () async {
      final initial = await container.read(textScaleProvider.future);
      expect(initial, 1);

      await container.read(textScaleProvider.notifier).set(1.5);
      expect(container.read(textScaleProvider).value, 1.5);

      // An out-of-list value is silently ignored.
      await container.read(textScaleProvider.notifier).set(2);
      expect(container.read(textScaleProvider).value, 1.5);
    });

    test('highContrast persists', () async {
      expect(await container.read(highContrastProvider.future), isFalse);
      await container.read(highContrastProvider.notifier).set(value: true);
      expect(container.read(highContrastProvider).value, isTrue);
    });
  });
}
