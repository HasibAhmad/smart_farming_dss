import 'package:drift/drift.dart';

import 'package:smart_farming_dss/data/db/user_state_database.dart';
import 'package:smart_farming_dss/domain/entities/evaluation_event.dart';
import 'package:smart_farming_dss/domain/repositories/evaluation_events_repository.dart';

class DriftEvaluationEventsRepository implements EvaluationEventsRepository {
  DriftEvaluationEventsRepository(this._db);
  final UserStateDatabase _db;

  @override
  Future<int> log({required String eventType, required String payloadJson}) {
    return _db
        .into(_db.evaluationEvents)
        .insert(
          EvaluationEventsCompanion.insert(
            eventType: eventType,
            payloadJson: payloadJson,
          ),
        );
  }

  @override
  Future<List<EvaluationEvent>> getAll() async {
    final rows = await (_db.select(
      _db.evaluationEvents,
    )..orderBy([(t) => OrderingTerm.asc(t.ts)])).get();
    return rows
        .map(
          (r) => EvaluationEvent(
            id: r.id,
            ts: r.ts,
            eventType: r.eventType,
            payloadJson: r.payloadJson,
          ),
        )
        .toList();
  }

  @override
  Future<void> deleteAll() async {
    await _db.delete(_db.evaluationEvents).go();
  }
}
