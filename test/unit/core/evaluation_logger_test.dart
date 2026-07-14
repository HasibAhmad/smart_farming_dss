// Explicit DateTime args (e.g. DateTime(2026, 1, 1)) are clearer than
// relying on DateTime's silent defaults; suppress the lint for this file.
// ignore_for_file: avoid_redundant_argument_values

import 'package:flutter_test/flutter_test.dart';

import 'package:smart_farming_dss/core/logging/evaluation_logger.dart';
import 'package:smart_farming_dss/data/db/user_state_database.dart';
import 'package:smart_farming_dss/data/repositories_impl/drift_evaluation_events_repository.dart';
import 'package:smart_farming_dss/domain/entities/evaluation_event.dart';

void main() {
  group('EvaluationLogger', () {
    late UserStateDatabase db;
    late EvaluationLogger logger;

    setUp(() {
      db = UserStateDatabase.inMemory();
      logger = EvaluationLogger(DriftEvaluationEventsRepository(db));
    });
    tearDown(() async => db.close());

    test('logs and reads back events with JSON payloads', () async {
      await logger.log(
        EvaluationEventType.languageSwitched,
        payload: {'from': 'en', 'to': 'fa'},
      );
      await logger.log(EvaluationEventType.appLaunched);
      final events = await logger.getAll();
      expect(events, hasLength(2));
      expect(events.first.eventType, 'languageSwitched');
      expect(events.first.payloadJson, contains('"to":"fa"'));
    });

    test('clear deletes all events', () async {
      await logger.log(EvaluationEventType.appLaunched);
      await logger.clear();
      final events = await logger.getAll();
      expect(events, isEmpty);
    });
  });

  group('EvaluationCsvEncoder', () {
    test('flattens known payload keys into columns and dumps the rest in '
        'extra_json', () {
      const enc = EvaluationCsvEncoder();
      final csv = enc.encode([
        EvaluationEvent(
          id: 1,
          ts: DateTime.utc(2026, 5, 2, 10),
          eventType: 'recommendationGenerated',
          payloadJson:
              '{"tool":"fertilizer","crop_id":42,"province_id":7,'
              '"area_jerib":2.5,"soil_simple_id":1,"yield_goal":"avg",'
              '"locale":"fa","extra":"ignored"}',
        ),
        EvaluationEvent(
          id: 2,
          ts: DateTime.utc(2026, 5, 2, 11),
          eventType: 'errorCaught',
          payloadJson: '{"msg":"bad,data"}',
        ),
      ]);
      final lines = const LineSplitter().convert(csv);
      expect(
        lines.first,
        'id,ts_iso,event_type,locale,tool,crop_id,province_id,area_jerib,'
        'soil_simple_id,yield_goal,path,extra_json',
      );
      // Known keys land in their own columns; the unknown "extra" key
      // ends up wrapped in the trailing extra_json column.
      expect(lines[1], contains(',fa,fertilizer,42,7,2.5,1,avg,,'));
      expect(lines[1], contains('"{""extra"":""ignored""}"'));
      // Comma in an unknown payload field must be quote-escaped.
      expect(lines[2], contains('"{""msg"":""bad,data""}"'));
    });
  });
}

// Hand-rolled splitter so we don't pull in dart:convert just for tests.
class LineSplitter {
  const LineSplitter();
  List<String> convert(String s) =>
      s.split('\n').where((l) => l.isNotEmpty).toList();
}
