import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

/// `GlobalCupertinoLocalizations` ships with strings for a fixed set of
/// locales that does NOT include Pashto (`ps`). When the app locale is
/// `ps_AF`, the standard delegate refuses to load and the framework throws
/// "locale not supported" — fatal in widget tests.
///
/// This delegate wraps the global one and falls back to English (`en`) for any
/// locale `GlobalCupertinoLocalizations` cannot serve, while still allowing
/// supported locales (Dari/`fa`, English/`en`) through unchanged. Our own
/// AppL10n delegate continues to serve Pashto text for the actual UI strings.
class FallbackCupertinoDelegate
    extends LocalizationsDelegate<CupertinoLocalizations> {
  const FallbackCupertinoDelegate();

  static const _fallback = Locale('en');

  @override
  bool isSupported(Locale locale) => true;

  @override
  Future<CupertinoLocalizations> load(Locale locale) {
    const delegate = GlobalCupertinoLocalizations.delegate;
    final use = delegate.isSupported(locale) ? locale : _fallback;
    return delegate.load(use);
  }

  @override
  bool shouldReload(LocalizationsDelegate<CupertinoLocalizations> old) => false;
}

/// Mirror of `FallbackCupertinoDelegate` for Material localizations.
/// `GlobalMaterialLocalizations` actually supports Pashto, but pairing the two
/// keeps fallback behavior consistent if we add more locales later.
class FallbackMaterialDelegate
    extends LocalizationsDelegate<MaterialLocalizations> {
  const FallbackMaterialDelegate();

  static const _fallback = Locale('en');

  @override
  bool isSupported(Locale locale) => true;

  @override
  Future<MaterialLocalizations> load(Locale locale) {
    const delegate = GlobalMaterialLocalizations.delegate;
    final use = delegate.isSupported(locale) ? locale : _fallback;
    return delegate.load(use);
  }

  @override
  bool shouldReload(LocalizationsDelegate<MaterialLocalizations> old) => false;
}

/// Standard delegate list used by both `MaterialApp` and the test harness.
const fallbackLocalizationDelegates = <LocalizationsDelegate<Object>>[
  FallbackMaterialDelegate(),
  FallbackCupertinoDelegate(),
  GlobalWidgetsLocalizations.delegate,
];
