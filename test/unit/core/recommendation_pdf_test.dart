import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'package:smart_farming_dss/core/pdf/recommendation_pdf.dart';
import 'package:smart_farming_dss/domain/dss/citation.dart';
import 'package:smart_farming_dss/domain/dss/recommendation.dart';
import 'package:smart_farming_dss/domain/dss/recommendation_warning.dart';
import 'package:smart_farming_dss/domain/dss/yield_goal.dart';
import 'package:smart_farming_dss/domain/entities/climate_zone.dart';

/// `RecommendationPdfBuilder.build` is a pure function — it returns Uint8List
/// PDF bytes without doing I/O. These tests verify it produces a non-empty
/// PDF for an English snapshot and that it accepts an RTL locale code
/// without throwing (Arabic-script glyphs render as boxes in the fallback
/// font; that's documented behaviour until a Vazirmatn TTF is bundled).
void main() {
  // Required so `rootBundle.load` (which the PDF font loader calls for
  // bundled Vazirmatn / Noto Naskh Arabic) resolves against the test
  // asset bundle.
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(initializeDateFormatting);
  Recommendation fixture() => Recommendation(
    id: 'rec_test',
    generatedAt: DateTime(2026, 5, 2, 10),
    inputs: const RecommendationInputs(
      cropId: 1,
      areaJerib: 5,
      climateZone: ClimateZone.temperate,
      yieldGoal: YieldGoal.provincialAverage,
    ),
    planVersion: kRecommendationPlanVersion,
    fertilizer: const FertilizerBlock(
      areaJerib: 5,
      ureaKgPerJerib: 50,
      dapKgPerJerib: 30,
      organicTonsPerJerib: 1.6,
      ureaKgTotal: 250,
      dapKgTotal: 150,
      organicTonsTotal: 8,
    ),
    warnings: const [
      RecommendationWarning(
        code: 'noProductionData',
        messageKey: 'warningNoProductionData',
        severity: WarningSeverity.info,
      ),
    ],
    citations: const [Citation(key: 'mail_agronomic_table')],
  );

  Map<String, String> labels() => const {
    'fertilizer': 'Fertilizer',
    'urea': 'Urea',
    'dap': 'DAP',
    'organic': 'Organic',
    'perJerib': '/jerib',
    'total': 'Total',
    'seed': 'Seed',
    'drill': 'Drill',
    'broadcast': 'Broadcast',
    'calendar': 'Calendar',
    'status': 'Status',
    'statusBefore': 'before',
    'statusOpen': 'open',
    'statusClosing': 'closing',
    'statusClosed': 'closed',
    'statusNoData': 'no data',
    'daysUntilSowOpens': 'days to sow opens',
    'daysUntilSowCloses': 'days to sow closes',
    'daysUntilHarvest': 'days to harvest',
    'benchmark': 'Benchmark',
    'provincialAvg': 'Province',
    'nationalAvg': 'National',
    'target': 'Target',
    'rotation': 'Rotation',
    'score': 'Score',
    'reason': 'Reason',
    'warnings': 'Warnings',
    'citations': 'Citations',
  };

  test('produces non-empty PDF bytes for an English snapshot', () async {
    final bytes = await const RecommendationPdfBuilder().build(
      rec: fixture(),
      localeCode: 'en',
      cropName: 'Wheat',
      title: 'Fertilizer planner',
      labels: labels(),
    );
    expect(bytes.length, greaterThan(1000));
    // PDF magic header: %PDF-
    expect(bytes[0], 0x25);
    expect(bytes[1], 0x50);
    expect(bytes[2], 0x44);
    expect(bytes[3], 0x46);
    expect(bytes[4], 0x2D);
  });

  test('does not throw for an RTL locale (font fallback)', () async {
    final bytes = await const RecommendationPdfBuilder().build(
      rec: fixture(),
      localeCode: 'fa',
      cropName: 'Wheat',
      title: 'Fertilizer planner',
      labels: labels(),
    );
    expect(bytes.length, greaterThan(1000));
  });
}
