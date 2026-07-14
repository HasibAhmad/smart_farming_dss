import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smart_farming_dss/app/app.dart';
import 'package:smart_farming_dss/app/providers.dart';
import 'package:smart_farming_dss/core/i18n/locale_provider.dart';
import 'package:smart_farming_dss/core/logging/evaluation_logger.dart';
import 'package:smart_farming_dss/core/logging/evaluation_logger_provider.dart';
import 'package:timezone/data/latest_all.dart' as tzdata;

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  // Required by flutter_local_notifications for zoned_schedule. Safe to
  // run before any UI renders.
  tzdata.initializeTimeZones();

  final container = ProviderContainer();
  unawaited(
    container
        .read(evaluationLoggerProvider)
        .log(
          EvaluationEventType.appLaunched,
          payload: {
            'platform': Platform.operatingSystem,
            'locale': container.read(localeProvider).toLanguageTag(),
          },
        ),
  );
  // Kick off an initial replan in the background — the app renders
  // immediately and the notification queue catches up shortly after. The
  // orchestrator itself honours the user's notifications-enabled switch.
  WidgetsBinding.instance.addPostFrameCallback((_) async {
    try {
      await container.read(notificationOrchestratorProvider).replan();
    } on Object {
      // Notifications are best-effort — never crash app launch on failure.
    }
  });

  runApp(
    UncontrolledProviderScope(
      container: container,
      child: const SmartFarmingApp(),
    ),
  );
}
