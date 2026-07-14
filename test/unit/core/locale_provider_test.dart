import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:smart_farming_dss/core/i18n/locale_provider.dart';
import 'package:smart_farming_dss/core/logging/evaluation_logger.dart';
import 'package:smart_farming_dss/core/logging/evaluation_logger_provider.dart';
import 'package:smart_farming_dss/data/db/user_state_database.dart';
import 'package:smart_farming_dss/data/repositories_impl/drift_evaluation_events_repository.dart';

/// In-memory logger override so `LocaleNotifier.set` can fire its
/// best-effort `languageSwitched` event without touching the real
/// user-state DB.
List<Override> _loggerOverrides() {
  final db = UserStateDatabase.inMemory();
  final logger = EvaluationLogger(DriftEvaluationEventsRepository(db));
  return [evaluationLoggerProvider.overrideWithValue(logger)];
}

void main() {
  group('LocaleNotifier', () {
    test('default locale is Dari (fa-AF)', () {
      final container = ProviderContainer(overrides: _loggerOverrides());
      addTearDown(container.dispose);
      expect(container.read(localeProvider), const Locale('fa', 'AF'));
    });

    test('set() updates state for supported locales', () {
      final container = ProviderContainer(overrides: _loggerOverrides());
      addTearDown(container.dispose);
      container.read(localeProvider.notifier).set(const Locale('en'));
      expect(container.read(localeProvider), const Locale('en'));
    });

    test('set() ignores unsupported locales', () {
      final container = ProviderContainer(overrides: _loggerOverrides());
      addTearDown(container.dispose);
      container.read(localeProvider.notifier).set(const Locale('fr'));
      expect(container.read(localeProvider), const Locale('fa', 'AF'));
    });
  });
}
