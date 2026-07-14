import 'dart:convert';

import 'package:smart_farming_dss/domain/entities/evaluation_event.dart';
import 'package:smart_farming_dss/domain/repositories/evaluation_events_repository.dart';

/// Typed evaluation event keys (CLAUDE.md §7.2). Using a closed enum here
/// keeps event names consistent in the exported CSV.
enum EvaluationEventType {
  appLaunched,
  screenViewed,
  recommendationGenerated,
  planSaved,
  planExported,
  planDeleted,
  languageSwitched,
  onboardingCompleted,
  errorCaught,
}

/// Append-only logger. All payloads serialise to JSON so the CSV exporter
/// can dump them as a single column without losing structure.
class EvaluationLogger {
  EvaluationLogger(this._repo);
  final EvaluationEventsRepository _repo;

  Future<void> log(
    EvaluationEventType type, {
    Map<String, Object?> payload = const {},
  }) {
    return _repo.log(eventType: type.name, payloadJson: jsonEncode(payload));
  }

  Future<List<EvaluationEvent>> getAll() => _repo.getAll();

  Future<void> clear() => _repo.deleteAll();
}

/// Encodes a list of [EvaluationEvent] as a CSV blob suitable for the share
/// sheet. The schema flattens the well-known payload keys into their own
/// columns so the thesis evaluation workbook does not need to parse JSON;
/// anything else lands in `extra_json` for traceability. Pure function.
class EvaluationCsvEncoder {
  const EvaluationCsvEncoder();

  static const _knownKeys = <String>{
    'locale',
    'tool',
    'crop_id',
    'province_id',
    'area_jerib',
    'soil_simple_id',
    'yield_goal',
    'path',
  };

  String encode(List<EvaluationEvent> events) {
    final buffer = StringBuffer()
      ..writeln(
        'id,ts_iso,event_type,locale,tool,crop_id,province_id,area_jerib,'
        'soil_simple_id,yield_goal,path,extra_json',
      );
    for (final e in events) {
      final parsed = _safeDecode(e.payloadJson);
      String col(String k) => _csvEscape((parsed[k] ?? '').toString());
      final extra = <String, Object?>{
        for (final entry in parsed.entries)
          if (!_knownKeys.contains(entry.key)) entry.key: entry.value,
      };
      buffer
        ..write(e.id)
        ..write(',')
        ..write(e.ts.toUtc().toIso8601String())
        ..write(',')
        ..write(_csvEscape(e.eventType))
        ..write(',')
        ..write(col('locale'))
        ..write(',')
        ..write(col('tool'))
        ..write(',')
        ..write(col('crop_id'))
        ..write(',')
        ..write(col('province_id'))
        ..write(',')
        ..write(col('area_jerib'))
        ..write(',')
        ..write(col('soil_simple_id'))
        ..write(',')
        ..write(col('yield_goal'))
        ..write(',')
        ..write(col('path'))
        ..write(',')
        ..writeln(extra.isEmpty ? '' : _csvEscape(jsonEncode(extra)));
    }
    return buffer.toString();
  }

  Map<String, Object?> _safeDecode(String raw) {
    if (raw.isEmpty) return const {};
    try {
      final v = jsonDecode(raw);
      if (v is Map<String, Object?>) return v;
      return const {};
    } on FormatException {
      return const {};
    }
  }

  String _csvEscape(String s) {
    if (s.contains(',') || s.contains('"') || s.contains('\n')) {
      return '"${s.replaceAll('"', '""')}"';
    }
    return s;
  }
}
