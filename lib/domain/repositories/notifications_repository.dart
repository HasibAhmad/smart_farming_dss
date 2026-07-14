import 'package:smart_farming_dss/domain/entities/notification_log_entry.dart';

abstract class NotificationsRepository {
  Future<List<NotificationLogEntry>> getAll();
  Future<int> recordScheduled({
    required int farmId,
    required String kind,
    required DateTime scheduledFor,
  });
  Future<void> recordFired(int id);
  Future<void> recordDismissed(int id);
  Future<void> deleteAll();
}
