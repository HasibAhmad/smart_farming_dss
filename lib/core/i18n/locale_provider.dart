import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:smart_farming_dss/core/logging/evaluation_logger.dart';
import 'package:smart_farming_dss/core/logging/evaluation_logger_provider.dart';

/// Supported locales, in display order: Dari first (primary, per
/// CLAUDE.md §6.1), Pashto second, English third.
const supportedLocales = <Locale>[
  Locale('fa', 'AF'),
  Locale('ps', 'AF'),
  Locale('en'),
];

const _defaultLocale = Locale('fa', 'AF');

final localeProvider = NotifierProvider<LocaleNotifier, Locale>(
  LocaleNotifier.new,
);

class LocaleNotifier extends Notifier<Locale> {
  @override
  Locale build() => _defaultLocale;

  void set(Locale locale) {
    if (!supportedLocales.contains(locale)) return;
    final previous = state;
    state = locale;
    if (previous == locale) return;
    // Evaluation logging is best-effort. Resolving the logger or
    // appending to the DB may throw in unit tests that don't bind a
    // user-state DB; swallow either failure so a language switch
    // always succeeds.
    try {
      final future = ref
          .read(evaluationLoggerProvider)
          .log(
            EvaluationEventType.languageSwitched,
            payload: {
              'from': previous.toLanguageTag(),
              'to': locale.toLanguageTag(),
            },
          );
      unawaited(future.catchError((_) {}));
    } on Object {
      // Swallow synchronous failures (e.g. provider resolution).
    }
  }
}
