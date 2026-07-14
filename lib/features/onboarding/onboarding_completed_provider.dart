import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:smart_farming_dss/app/providers.dart';
import 'package:smart_farming_dss/core/logging/evaluation_logger.dart';
import 'package:smart_farming_dss/core/logging/evaluation_logger_provider.dart';

/// `app_settings` key tracking whether the user has completed the
/// first-launch onboarding carousel (Phase 16.2).
const String onboardingCompletedKey = 'onboarding_completed';

/// Whether the onboarding flow has been completed at least once.
/// `false` on a fresh install; flips to `true` when the user taps
/// "Get started" or "Skip" on the carousel.
final onboardingCompletedProvider =
    AsyncNotifierProvider<OnboardingCompletedNotifier, bool>(
      OnboardingCompletedNotifier.new,
    );

class OnboardingCompletedNotifier extends AsyncNotifier<bool> {
  @override
  Future<bool> build() async {
    final raw = await ref
        .read(appSettingsRepositoryProvider)
        .get(onboardingCompletedKey);
    return raw == 'true';
  }

  /// Mark onboarding as done. Persisted so subsequent cold starts skip
  /// the carousel.
  Future<void> complete() async {
    state = const AsyncData(true);
    await ref
        .read(appSettingsRepositoryProvider)
        .set(onboardingCompletedKey, 'true');
    unawaited(
      ref
          .read(evaluationLoggerProvider)
          .log(EvaluationEventType.onboardingCompleted),
    );
  }
}
