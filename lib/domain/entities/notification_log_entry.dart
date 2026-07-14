/// One row from `notifications_log`. The scheduler writes a row when it
/// queues a trigger; later, the repository's `recordFired` / `recordDismissed`
/// methods update the timestamps as the platform delivers the notification.
class NotificationLogEntry {
  const NotificationLogEntry({
    required this.id,
    required this.kind,
    required this.scheduledFor,
    this.farmId,
    this.firedAt,
    this.dismissedAt,
  });

  final int id;
  final String kind;
  final DateTime scheduledFor;
  final int? farmId;
  final DateTime? firedAt;
  final DateTime? dismissedAt;
}
