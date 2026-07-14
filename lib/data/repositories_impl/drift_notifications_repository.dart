import 'package:drift/drift.dart';

import 'package:smart_farming_dss/data/db/user_state_database.dart';
import 'package:smart_farming_dss/domain/entities/notification_log_entry.dart';
import 'package:smart_farming_dss/domain/repositories/notifications_repository.dart';

class DriftNotificationsRepository implements NotificationsRepository {
  DriftNotificationsRepository(this._db);
  final UserStateDatabase _db;

  @override
  Future<List<NotificationLogEntry>> getAll() async {
    final rows = await (_db.select(
      _db.notificationsLog,
    )..orderBy([(t) => OrderingTerm.desc(t.scheduledFor)])).get();
    return rows
        .map(
          (r) => NotificationLogEntry(
            id: r.id,
            kind: r.kind,
            scheduledFor: r.scheduledFor,
            farmId: r.farmId,
            firedAt: r.firedAt,
            dismissedAt: r.dismissedAt,
          ),
        )
        .toList();
  }

  @override
  Future<int> recordScheduled({
    required int farmId,
    required String kind,
    required DateTime scheduledFor,
  }) {
    return _db
        .into(_db.notificationsLog)
        .insert(
          NotificationsLogCompanion.insert(
            farmId: Value(farmId),
            kind: kind,
            scheduledFor: scheduledFor,
          ),
        );
  }

  @override
  Future<void> recordFired(int id) async {
    await (_db.update(_db.notificationsLog)..where((t) => t.id.equals(id)))
        .write(NotificationsLogCompanion(firedAt: Value(DateTime.now())));
  }

  @override
  Future<void> recordDismissed(int id) async {
    await (_db.update(_db.notificationsLog)..where((t) => t.id.equals(id)))
        .write(NotificationsLogCompanion(dismissedAt: Value(DateTime.now())));
  }

  @override
  Future<void> deleteAll() async {
    await _db.delete(_db.notificationsLog).go();
  }
}
