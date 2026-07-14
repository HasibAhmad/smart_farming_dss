import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:smart_farming_dss/app/providers.dart';

/// Settings keys for accessibility / appearance toggles (CLAUDE.md §10
/// Phase 14). Persisted in the user-state `app_settings` table so that
/// preferences survive a cold restart.
const String themeModeKey = 'theme_mode';
const String textScaleKey = 'text_scale';
const String highContrastKey = 'high_contrast';

/// Active app theme mode. Backed by `app_settings.theme_mode` ∈
/// {`system`,`light`,`dark`}, defaults to `system`.
final themeModeProvider = AsyncNotifierProvider<ThemeModeNotifier, ThemeMode>(
  ThemeModeNotifier.new,
);

class ThemeModeNotifier extends AsyncNotifier<ThemeMode> {
  @override
  Future<ThemeMode> build() async {
    final raw = await ref.read(appSettingsRepositoryProvider).get(themeModeKey);
    return _decode(raw);
  }

  Future<void> set(ThemeMode mode) async {
    state = AsyncData(mode);
    await ref
        .read(appSettingsRepositoryProvider)
        .set(themeModeKey, _encode(mode));
  }

  static ThemeMode _decode(String? raw) {
    switch (raw) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      default:
        return ThemeMode.system;
    }
  }

  static String _encode(ThemeMode mode) {
    switch (mode) {
      case ThemeMode.light:
        return 'light';
      case ThemeMode.dark:
        return 'dark';
      case ThemeMode.system:
        return 'system';
    }
  }
}

/// Three-step text-scale toggle (CLAUDE.md §10 Phase 14: 1.0× / 1.2× /
/// 1.5×). Stored as a string so the settings table stays string-typed.
final textScaleProvider = AsyncNotifierProvider<TextScaleNotifier, double>(
  TextScaleNotifier.new,
);

const List<double> kTextScaleOptions = <double>[1, 1.2, 1.5];

class TextScaleNotifier extends AsyncNotifier<double> {
  @override
  Future<double> build() async {
    final raw = await ref.read(appSettingsRepositoryProvider).get(textScaleKey);
    final parsed = double.tryParse(raw ?? '');
    if (parsed != null && kTextScaleOptions.contains(parsed)) return parsed;
    return 1.0;
  }

  Future<void> set(double scale) async {
    if (!kTextScaleOptions.contains(scale)) return;
    state = AsyncData(scale);
    await ref
        .read(appSettingsRepositoryProvider)
        .set(textScaleKey, scale.toString());
  }
}

/// User-forced high-contrast override. The OS already drives this via
/// `MediaQuery.highContrast`; this provider lets the user opt in
/// explicitly even on a device that does not request it.
final highContrastProvider = AsyncNotifierProvider<HighContrastNotifier, bool>(
  HighContrastNotifier.new,
);

class HighContrastNotifier extends AsyncNotifier<bool> {
  @override
  Future<bool> build() async {
    final raw = await ref
        .read(appSettingsRepositoryProvider)
        .get(highContrastKey);
    return raw == 'true';
  }

  Future<void> set({required bool value}) async {
    state = AsyncData(value);
    await ref
        .read(appSettingsRepositoryProvider)
        .set(highContrastKey, value.toString());
  }
}
