// Long lines stem from chained l10n calls inside string interpolations.
// ignore_for_file: lines_longer_than_80_chars

import 'dart:typed_data';

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import 'package:smart_farming_dss/core/date/date_formatting.dart';
import 'package:smart_farming_dss/core/date/solar_hijri_adapter.dart';
import 'package:smart_farming_dss/core/pdf/pdf_fonts.dart';
import 'package:smart_farming_dss/domain/dss/calendar_status.dart';
import 'package:smart_farming_dss/domain/dss/recommendation.dart';

/// Generates a PDF for a saved [Recommendation]. Pure function: takes a
/// recommendation + locale, returns bytes. No I/O — caller handles sharing.
class RecommendationPdfBuilder {
  const RecommendationPdfBuilder();

  /// Build PDF bytes for [rec] in [localeCode] (`fa` | `ps` | `en`).
  /// [cropName] is the user-facing crop title (caller resolves it from the
  /// repository because the engine doesn't carry it).
  Future<Uint8List> build({
    required Recommendation rec,
    required String localeCode,
    required String cropName,
    required String title,
    required Map<String, String> labels,
  }) async {
    final fonts = await PdfFonts.load(localeCode);
    final theme = pw.ThemeData.withFont(
      base: fonts.regular,
      bold: fonts.bold,
      fontFallback: fonts.fallback,
    );
    final isRtl = localeCode == 'fa' || localeCode == 'ps';

    final doc = pw.Document(theme: theme);
    final dateLabel = SolarHijriFormatter.formatBilingual(
      SolarHijriAdapter.fromGregorian(rec.generatedAt),
      localeCode,
    );

    doc.addPage(
      pw.MultiPage(
        textDirection: isRtl ? pw.TextDirection.rtl : pw.TextDirection.ltr,
        pageFormat: PdfPageFormat.a4,
        build: (context) => [
          pw.Header(
            level: 0,
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text(title, style: const pw.TextStyle(fontSize: 22)),
                pw.SizedBox(height: 4),
                pw.Text(cropName, style: const pw.TextStyle(fontSize: 16)),
                pw.Text(dateLabel, style: const pw.TextStyle(fontSize: 10)),
              ],
            ),
          ),
          if (rec.fertilizer case final f?)
            _section(labels['fertilizer']!, [
              _row(
                '${labels['urea']} ${labels['perJerib']}',
                _fmt(f.ureaKgPerJerib, 'kg'),
              ),
              _row(
                '${labels['dap']} ${labels['perJerib']}',
                _fmt(f.dapKgPerJerib, 'kg'),
              ),
              _row(
                '${labels['organic']} ${labels['perJerib']}',
                _fmt(f.organicTonsPerJerib, 't'),
              ),
              pw.SizedBox(height: 4),
              _row(
                '${labels['urea']} ${labels['total']}',
                _fmt(f.ureaKgTotal, 'kg'),
              ),
              _row(
                '${labels['dap']} ${labels['total']}',
                _fmt(f.dapKgTotal, 'kg'),
              ),
              _row(
                '${labels['organic']} ${labels['total']}',
                _fmt(f.organicTonsTotal, 't'),
              ),
            ]),
          if (rec.seed case final s?)
            _section(labels['seed']!, [
              if (s.drillKgPerJeribMin != null)
                _row(
                  labels['drill']!,
                  '${_fmt(s.drillKgPerJeribMin, 'kg')}–${_fmt(s.drillKgPerJeribMax, 'kg')}',
                ),
              if (s.broadcastKgPerJeribMin != null)
                _row(
                  labels['broadcast']!,
                  '${_fmt(s.broadcastKgPerJeribMin, 'kg')}–${_fmt(s.broadcastKgPerJeribMax, 'kg')}',
                ),
            ]),
          if (rec.calendar case final c?)
            _section(labels['calendar']!, [
              _row(labels['status']!, _statusLabel(c.status, labels)),
              if (c.daysUntilSowOpens != null)
                _row(labels['daysUntilSowOpens']!, '${c.daysUntilSowOpens}'),
              if (c.daysUntilSowCloses != null)
                _row(labels['daysUntilSowCloses']!, '${c.daysUntilSowCloses}'),
              if (c.daysUntilHarvestStart != null)
                _row(labels['daysUntilHarvest']!, '${c.daysUntilHarvestStart}'),
            ]),
          if (rec.benchmark case final b?)
            _section(labels['benchmark']!, [
              _row(
                labels['provincialAvg']!,
                _fmt(b.provincialAverageTPerHa, 't/ha'),
              ),
              _row(
                labels['nationalAvg']!,
                _fmt(b.nationalAverageTPerHa, 't/ha'),
              ),
              _row(labels['target']!, _fmt(b.targetYieldTPerHa, 't/ha')),
            ]),
          if (rec.rotation case final r?)
            _section(labels['rotation']!, [
              _row(labels['score']!, '${r.score}'),
              _row(labels['reason']!, r.reasonKey),
            ]),
          if (rec.warnings.isNotEmpty)
            _section(labels['warnings']!, [
              for (final w in rec.warnings)
                pw.Bullet(text: '${w.severity.name}: ${w.code}'),
            ]),
          if (rec.citations.isNotEmpty)
            _section(labels['citations']!, [
              for (final c in rec.citations) pw.Bullet(text: c.key),
            ]),
        ],
      ),
    );

    return doc.save();
  }

  pw.Widget _section(String title, List<pw.Widget> children) {
    return pw.Container(
      margin: const pw.EdgeInsets.only(top: 12),
      padding: const pw.EdgeInsets.all(8),
      decoration: pw.BoxDecoration(
        border: pw.Border.all(color: PdfColors.grey400, width: 0.5),
        borderRadius: const pw.BorderRadius.all(pw.Radius.circular(4)),
      ),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text(
            title,
            style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 6),
          ...children,
        ],
      ),
    );
  }

  pw.Widget _row(String label, String value) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 1),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          pw.Text(label),
          pw.Text(value, style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
        ],
      ),
    );
  }

  String _fmt(double? v, String unit) {
    if (v == null) return '—';
    return '${v.toStringAsFixed(2)} $unit';
  }

  String _statusLabel(CalendarStatus s, Map<String, String> labels) {
    switch (s) {
      case CalendarStatus.beforeWindow:
        return labels['statusBefore'] ?? 'before';
      case CalendarStatus.windowOpen:
        return labels['statusOpen'] ?? 'open';
      case CalendarStatus.windowClosing:
        return labels['statusClosing'] ?? 'closing';
      case CalendarStatus.windowClosedUntilNextYear:
        return labels['statusClosed'] ?? 'closed';
      case CalendarStatus.noData:
        return labels['statusNoData'] ?? 'no data';
    }
  }
}
