// Explicit DateTime args (e.g. DateTime(2026, 1, 1)) are clearer than
// relying on DateTime's silent defaults; suppress the lint for this file.
// ignore_for_file: avoid_redundant_argument_values

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:smart_farming_dss/app/providers.dart';
import 'package:smart_farming_dss/data/db/user_state_database.dart';
import 'package:smart_farming_dss/domain/dss/recommendation.dart';
import 'package:smart_farming_dss/domain/dss/yield_goal.dart';
import 'package:smart_farming_dss/domain/entities/climate_zone.dart';
import 'package:smart_farming_dss/domain/entities/farm.dart';
import 'package:smart_farming_dss/features/insights/insights_providers.dart';

/// Aggregates over the user-state DB: total farms / area, total plans,
/// cumulative fertilizer totals from saved recommendation snapshots.
void main() {
  late UserStateDatabase db;

  setUp(() => db = UserStateDatabase.inMemory());
  tearDown(() async => db.close());

  test('returns zeroes when no farms / no plans saved', () async {
    final c = ProviderContainer(
      overrides: [userStateDatabaseProvider.overrideWithValue(db)],
    );
    addTearDown(c.dispose);
    final agg = await c.read(insightsAggregateProvider.future);
    expect(agg.totalFarms, 0);
    expect(agg.totalPlans, 0);
    expect(agg.totalAreaJerib, 0.0);
    expect(agg.cumulativeUreaKg, 0.0);
  });

  test(
    'aggregates farms area, plan count, and cumulative fertilizer',
    () async {
      final c = ProviderContainer(
        overrides: [userStateDatabaseProvider.overrideWithValue(db)],
      );
      addTearDown(c.dispose);

      final farmRepo = c.read(farmRepositoryProvider);
      await farmRepo.create(
        Farm(
          id: 0,
          name: 'A',
          provinceId: 1,
          areaJerib: 3,
          soilTypeId: 1,
          createdAt: DateTime(2026, 1, 1),
        ),
      );
      await farmRepo.create(
        Farm(
          id: 0,
          name: 'B',
          provinceId: 2,
          areaJerib: 7,
          soilTypeId: 1,
          createdAt: DateTime(2026, 2, 1),
        ),
      );

      final recRepo = c.read(recommendationsRepositoryProvider);
      Recommendation rec(int cropId, double urea, double dap, double org) =>
          Recommendation(
            id: 'r$cropId',
            generatedAt: DateTime(2026, cropId, 1),
            inputs: RecommendationInputs(
              cropId: cropId,
              areaJerib: 5,
              climateZone: ClimateZone.temperate,
              yieldGoal: YieldGoal.provincialAverage,
            ),
            planVersion: kRecommendationPlanVersion,
            fertilizer: FertilizerBlock(
              areaJerib: 5,
              ureaKgTotal: urea,
              dapKgTotal: dap,
              organicTonsTotal: org,
            ),
          );
      await recRepo.save(rec(1, 100, 30, 1.5), language: 'en');
      await recRepo.save(rec(2, 50, 20, 0.5), language: 'fa');

      final agg = await c.read(insightsAggregateProvider.future);
      expect(agg.totalFarms, 2);
      expect(agg.totalAreaJerib, 10);
      expect(agg.totalPlans, 2);
      expect(agg.cumulativeUreaKg, 150);
      expect(agg.cumulativeDapKg, 50);
      expect(agg.cumulativeOrganicTons, 2.0);
      expect(agg.plansPerMonth.length, 2);
    },
  );
}
