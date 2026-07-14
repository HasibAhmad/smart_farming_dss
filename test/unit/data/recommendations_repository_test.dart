// Explicit DateTime args (e.g. DateTime(2026, 5, 1)) are clearer than
// relying on DateTime's silent defaults; suppress the lint for this file.
// ignore_for_file: avoid_redundant_argument_values

import 'package:flutter_test/flutter_test.dart';

import 'package:smart_farming_dss/data/db/user_state_database.dart';
import 'package:smart_farming_dss/data/repositories_impl/drift_recommendations_repository.dart';
import 'package:smart_farming_dss/domain/dss/calendar_status.dart';
import 'package:smart_farming_dss/domain/dss/citation.dart';
import 'package:smart_farming_dss/domain/dss/recommendation.dart';
import 'package:smart_farming_dss/domain/dss/recommendation_warning.dart';
import 'package:smart_farming_dss/domain/dss/solar_hijri_date.dart';
import 'package:smart_farming_dss/domain/dss/yield_goal.dart';
import 'package:smart_farming_dss/domain/entities/calendar_window.dart';
import 'package:smart_farming_dss/domain/entities/climate_zone.dart';

Recommendation _fixture({
  String id = 'rec_fixture',
  DateTime? generatedAt,
  int? farmId = 7,
}) {
  return Recommendation(
    id: id,
    generatedAt: generatedAt ?? DateTime(2026, 5, 1, 9),
    inputs: RecommendationInputs(
      cropId: 1,
      areaJerib: 5,
      climateZone: ClimateZone.temperate,
      yieldGoal: YieldGoal.plus20,
      farmId: farmId,
      provinceId: 1,
      soilSimpleId: 2,
      today: const SolarHijriDate(year: 1404, month: 2, day: 24),
    ),
    planVersion: 1,
    fertilizer: const FertilizerBlock(
      areaJerib: 5,
      ureaKgPerJerib: 55,
      dapKgPerJerib: 33,
      ureaKgTotal: 275,
      dapKgTotal: 165,
    ),
    calendar: const CalendarBlock(
      status: CalendarStatus.windowOpen,
      daysUntilSowOpens: 0,
      daysUntilSowCloses: 14,
      source: CalendarWindow(
        id: 1,
        cropId: 1,
        hasCompleteData: true,
        citationKey: 'mail_calendar_1403',
        sowStart: CalendarPoint(week: 1, month: 2),
        sowEnd: CalendarPoint(week: 4, month: 3),
      ),
    ),
    market: const FertilizerMarket(
      ureaAvailable: true,
      dapAvailable: true,
      sourceYearSolarHijri: '1403',
    ),
    warnings: const [
      RecommendationWarning(
        code: 'aboveProvincialP90',
        messageKey: 'warningAboveProvincialP90',
        severity: WarningSeverity.caution,
        args: ['3.50', '3.20'],
      ),
    ],
    citations: const [
      Citation(key: 'mail_agronomic_1403'),
      Citation(key: 'fao_soil_atlas_2020'),
    ],
  );
}

void main() {
  late UserStateDatabase db;

  setUp(() {
    db = UserStateDatabase.inMemory();
  });

  tearDown(() async {
    await db.close();
  });

  test('save + getAll round-trips a recommendation losslessly', () async {
    final repo = DriftRecommendationsRepository(db);
    final rec = _fixture();

    final id = await repo.save(rec, language: 'en');
    expect(id, greaterThan(0));

    final all = await repo.getAll();
    expect(all, hasLength(1));
    final got = all.single;
    expect(got.id, rec.id);
    expect(got.inputs.cropId, rec.inputs.cropId);
    expect(got.inputs.yieldGoal, YieldGoal.plus20);
    expect(got.fertilizer!.ureaKgTotal, 275);
    expect(got.calendar!.status, CalendarStatus.windowOpen);
    expect(got.calendar!.source!.sowStart!.month, 2);
    expect(got.market!.sourceYearSolarHijri, '1403');
    expect(got.warnings, hasLength(1));
    expect(got.warnings.first.severity, WarningSeverity.caution);
    expect(got.citations.map((c) => c.key), [
      'mail_agronomic_1403',
      'fao_soil_atlas_2020',
    ]);
  });

  test('getForFarm filters by farmId', () async {
    final repo = DriftRecommendationsRepository(db);
    await repo.save(
      _fixture(id: 'a', generatedAt: DateTime(2026, 5, 1), farmId: 1),
      language: 'en',
    );
    await repo.save(
      _fixture(id: 'b', generatedAt: DateTime(2026, 5, 2), farmId: 2),
      language: 'en',
    );
    final farm1 = await repo.getForFarm(1);
    expect(farm1.map((r) => r.id), ['a']);
    final farm2 = await repo.getForFarm(2);
    expect(farm2.map((r) => r.id), ['b']);
  });

  test('latest returns the newest by generatedAt', () async {
    final repo = DriftRecommendationsRepository(db);
    await repo.save(
      _fixture(id: 'older', generatedAt: DateTime(2026, 4, 30)),
      language: 'en',
    );
    await repo.save(
      _fixture(id: 'newer', generatedAt: DateTime(2026, 5, 5)),
      language: 'en',
    );
    final latest = await repo.latest();
    expect(latest, isNotNull);
    expect(latest!.id, 'newer');
  });
}
