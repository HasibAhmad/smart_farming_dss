import 'package:flutter/services.dart' show rootBundle;
import 'package:pdf/widgets.dart' as pw;

/// Locale-aware font loader for the PDF generator.
///
/// The `pdf` package ships only Latin built-in fonts (Helvetica, Times,
/// Courier). For Dari/Pashto (Arabic script) we ship Vazirmatn as the
/// primary face plus Noto Naskh Arabic as a `fontFallback` for the
/// Pashto-specific glyphs Vazirmatn doesn't cover (CLAUDE.md §6.3).
///
/// English uses the built-in Helvetica — Latin glyphs render perfectly
/// without an asset.
class PdfFonts {
  const PdfFonts({required this.regular, required this.fallback, this.bold});

  /// Primary font applied to every text run by the PDF theme.
  final pw.Font regular;

  /// Bold variant. `null` when the regular face is used for both
  /// (e.g. Helvetica auto-bolds via the PDF stack).
  final pw.Font? bold;

  /// Glyph fallbacks searched in order when [regular] / [bold] don't
  /// have a glyph. Empty for Latin-only locales.
  final List<pw.Font> fallback;

  /// Load fonts appropriate for [localeCode] (`fa` | `ps` | `en`).
  ///
  /// Throws if the bundled font assets are missing for fa/ps — that is
  /// a build-time misconfiguration (forgetting to declare them in
  /// `pubspec.yaml` or removing `assets/fonts/*.ttf`) and silently
  /// falling back to Helvetica produces unreadable Dari/Pashto PDFs.
  static Future<PdfFonts> load(String localeCode) async {
    if (localeCode == 'fa' || localeCode == 'ps') {
      final regular = pw.Font.ttf(
        await rootBundle.load('assets/fonts/Vazirmatn-Regular.ttf'),
      );
      final bold = pw.Font.ttf(
        await rootBundle.load('assets/fonts/Vazirmatn-Bold.ttf'),
      );
      final notoNaskh = pw.Font.ttf(
        await rootBundle.load('assets/fonts/NotoNaskhArabic-Regular.ttf'),
      );
      return PdfFonts(
        regular: regular,
        bold: bold,
        // Noto Naskh Arabic covers Pashto-specific glyphs (e.g. ټ ډ ږ)
        // that Vazirmatn omits; Helvetica picks up any stray Latin.
        fallback: [notoNaskh, pw.Font.helvetica()],
      );
    }
    return PdfFonts(
      regular: pw.Font.helvetica(),
      bold: pw.Font.helveticaBold(),
      fallback: const [],
    );
  }
}
