import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:smart_farming_dss/app/router.dart';
import 'package:smart_farming_dss/app/theme/app_theme.dart';
import 'package:smart_farming_dss/core/i18n/fallback_cupertino_delegate.dart';
import 'package:smart_farming_dss/core/i18n/locale_provider.dart';
import 'package:smart_farming_dss/features/settings/accessibility_providers.dart';
import 'package:smart_farming_dss/l10n/generated/app_localizations.dart';

class SmartFarmingApp extends ConsumerWidget {
  const SmartFarmingApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);
    final locale = ref.watch(localeProvider);
    final themeMode = ref
        .watch(themeModeProvider)
        .maybeWhen(data: (m) => m, orElse: () => ThemeMode.system);
    final textScale = ref
        .watch(textScaleProvider)
        .maybeWhen(data: (s) => s, orElse: () => 1.0);
    final highContrast = ref
        .watch(highContrastProvider)
        .maybeWhen(data: (v) => v, orElse: () => false);

    final lightTheme = AppTheme.withLocaleFonts(
      highContrast ? AppTheme.highContrast() : AppTheme.light(),
      locale,
    );
    final darkTheme = AppTheme.withLocaleFonts(AppTheme.dark(), locale);

    return MaterialApp.router(
      onGenerateTitle: (ctx) => AppL10n.of(ctx).appTitle,
      debugShowCheckedModeBanner: false,
      theme: lightTheme,
      darkTheme: darkTheme,
      highContrastTheme: AppTheme.withLocaleFonts(
        AppTheme.highContrast(),
        locale,
      ),
      themeMode: themeMode,
      locale: locale,
      supportedLocales: supportedLocales,
      localizationsDelegates: const [
        AppL10n.delegate,
        ...fallbackLocalizationDelegates,
      ],
      routerConfig: router,
      builder: (context, child) {
        if (child == null) return const SizedBox.shrink();
        return MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: TextScaler.linear(textScale)),
          child: child,
        );
      },
    );
  }
}
