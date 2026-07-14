import 'dart:convert';

import 'package:smart_farming_dss/data/serializers/recommendation_codec.dart';
import 'package:smart_farming_dss/domain/dss/recommendation.dart';
import 'package:smart_farming_dss/domain/entities/climate_zone.dart';
import 'package:smart_farming_dss/domain/entities/diary_entry.dart';
import 'package:smart_farming_dss/domain/entities/farm.dart';

/// Schema version of the backup payload. Bump when a breaking change lands.
const int kBackupSchemaVersion = 1;

/// Whole-app snapshot captured by [BackupCodec.encode]. Carries everything
/// stored in `user_state.db` so a restore on a fresh device reconstructs
/// the user's farms, diary, and saved plans.
class AppBackup {
  const AppBackup({
    required this.schemaVersion,
    required this.exportedAt,
    required this.farms,
    required this.diary,
    required this.recommendations,
    required this.settings,
  });

  final int schemaVersion;
  final DateTime exportedAt;
  final List<Farm> farms;
  final List<DiaryEntry> diary;
  final List<Recommendation> recommendations;
  final Map<String, String?> settings;
}

/// Pure-Dart encoder/decoder for [AppBackup]. JSON is the wire format so
/// the user can inspect the file or copy it between phones.
class BackupCodec {
  const BackupCodec();

  String encode(AppBackup backup) {
    final map = <String, Object?>{
      'schemaVersion': backup.schemaVersion,
      'exportedAt': backup.exportedAt.toUtc().toIso8601String(),
      'farms': backup.farms.map(_encodeFarm).toList(),
      'diary': backup.diary.map(_encodeDiary).toList(),
      'recommendations': backup.recommendations
          .map((r) => jsonDecode(RecommendationCodec.encode(r)))
          .toList(),
      'settings': backup.settings,
    };
    return const JsonEncoder.withIndent('  ').convert(map);
  }

  AppBackup decode(String json) {
    final map = jsonDecode(json) as Map<String, Object?>;
    final schema = map['schemaVersion']! as int;
    if (schema > kBackupSchemaVersion) {
      throw FormatException(
        'Unsupported backup schema version: $schema (max '
        '$kBackupSchemaVersion)',
      );
    }
    return AppBackup(
      schemaVersion: schema,
      exportedAt: DateTime.parse(map['exportedAt']! as String),
      farms: (map['farms']! as List)
          .map((e) => _decodeFarm(e as Map<String, Object?>))
          .toList(),
      diary: (map['diary']! as List)
          .map((e) => _decodeDiary(e as Map<String, Object?>))
          .toList(),
      recommendations: (map['recommendations']! as List)
          .map((e) => RecommendationCodec.decode(jsonEncode(e)))
          .toList(),
      settings: ((map['settings'] as Map?) ?? const {}).map(
        (k, v) => MapEntry(k as String, v as String?),
      ),
    );
  }

  Map<String, Object?> _encodeFarm(Farm f) => {
    'id': f.id,
    'name': f.name,
    'provinceId': f.provinceId,
    'areaJerib': f.areaJerib,
    'soilTypeId': f.soilTypeId,
    'createdAt': f.createdAt.toUtc().toIso8601String(),
    'climateOverride': f.climateOverride?.dbValue,
    'notes': f.notes,
  };

  Farm _decodeFarm(Map<String, Object?> m) => Farm(
    id: m['id']! as int,
    name: m['name']! as String,
    provinceId: m['provinceId']! as int,
    areaJerib: (m['areaJerib']! as num).toDouble(),
    soilTypeId: m['soilTypeId']! as int,
    createdAt: DateTime.parse(m['createdAt']! as String),
    climateOverride: m['climateOverride'] == null
        ? null
        : ClimateZone.fromDb(m['climateOverride']! as String),
    notes: m['notes'] as String?,
  );

  Map<String, Object?> _encodeDiary(DiaryEntry e) => {
    'id': e.id,
    'farmId': e.farmId,
    'cropId': e.cropId,
    'plantedOn': e.plantedOn.toUtc().toIso8601String(),
    'expectedHarvestOn': e.expectedHarvestOn?.toUtc().toIso8601String(),
    'actualYieldT': e.actualYieldT,
    'notes': e.notes,
    'photoPath': e.photoPath,
  };

  DiaryEntry _decodeDiary(Map<String, Object?> m) => DiaryEntry(
    id: m['id']! as int,
    farmId: m['farmId']! as int,
    cropId: m['cropId']! as int,
    plantedOn: DateTime.parse(m['plantedOn']! as String),
    expectedHarvestOn: m['expectedHarvestOn'] == null
        ? null
        : DateTime.parse(m['expectedHarvestOn']! as String),
    actualYieldT: (m['actualYieldT'] as num?)?.toDouble(),
    notes: m['notes'] as String?,
    photoPath: m['photoPath'] as String?,
  );
}
