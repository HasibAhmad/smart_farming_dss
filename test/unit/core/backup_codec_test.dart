// Explicit DateTime args (e.g. DateTime(2026, 1, 1)) are clearer than
// relying on DateTime's silent defaults; suppress the lint for this file.
// ignore_for_file: avoid_redundant_argument_values

import 'package:flutter_test/flutter_test.dart';

import 'package:smart_farming_dss/core/backup/backup_codec.dart';
import 'package:smart_farming_dss/domain/dss/recommendation.dart';
import 'package:smart_farming_dss/domain/dss/yield_goal.dart';
import 'package:smart_farming_dss/domain/entities/climate_zone.dart';
import 'package:smart_farming_dss/domain/entities/diary_entry.dart';
import 'package:smart_farming_dss/domain/entities/farm.dart';

void main() {
  test('round-trips farms, diary, recommendations, settings', () {
    final original = AppBackup(
      schemaVersion: kBackupSchemaVersion,
      exportedAt: DateTime.utc(2026, 5, 2, 12),
      farms: [
        Farm(
          id: 1,
          name: 'A',
          provinceId: 7,
          areaJerib: 4.5,
          soilTypeId: 2,
          createdAt: DateTime.utc(2026, 1, 15),
          climateOverride: ClimateZone.warm,
          notes: 'sandy near river',
        ),
      ],
      diary: [
        DiaryEntry(
          id: 1,
          farmId: 1,
          cropId: 3,
          plantedOn: DateTime.utc(2026, 4, 1),
          actualYieldT: 3.2,
        ),
      ],
      recommendations: [
        Recommendation(
          id: 'rec_1',
          generatedAt: DateTime.utc(2026, 4, 2),
          inputs: const RecommendationInputs(
            cropId: 3,
            areaJerib: 4.5,
            climateZone: ClimateZone.warm,
            yieldGoal: YieldGoal.provincialAverage,
          ),
          planVersion: kRecommendationPlanVersion,
        ),
      ],
      settings: {'active_farm_id': '1'},
    );

    const codec = BackupCodec();
    final json = codec.encode(original);
    final decoded = codec.decode(json);

    expect(decoded.farms, hasLength(1));
    expect(decoded.farms.first.name, 'A');
    expect(decoded.farms.first.climateOverride, ClimateZone.warm);
    expect(decoded.diary, hasLength(1));
    expect(decoded.diary.first.actualYieldT, 3.2);
    expect(decoded.recommendations, hasLength(1));
    expect(decoded.recommendations.first.id, 'rec_1');
    expect(decoded.settings['active_farm_id'], '1');
  });

  test('rejects backups with a higher schema version', () {
    const codec = BackupCodec();
    const json =
        '{"schemaVersion": 9999, "exportedAt": "2026-01-01T00:00:00Z",'
        ' "farms": [], "diary": [], "recommendations": [], "settings": {}}';
    expect(() => codec.decode(json), throwsFormatException);
  });
}
