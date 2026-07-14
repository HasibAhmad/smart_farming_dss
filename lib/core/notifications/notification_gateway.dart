// LocalNotificationGateway and ScheduledTrigger are referenced in docs but
// not always in scope here; suppress the lint.
// ignore_for_file: comment_references

import 'package:smart_farming_dss/domain/dss/notification_scheduler.dart';

/// Platform-agnostic interface for the notification scheduler. Production
/// uses [LocalNotificationGateway] (flutter_local_notifications); tests
/// override with an in-memory fake.
abstract class NotificationGateway {
  /// Initialise the platform plugin and request permissions if needed. Safe
  /// to call multiple times — implementations are idempotent.
  Future<void> init();

  /// Cancel every previously-scheduled notification. Used before re-planning
  /// so we don't accumulate stale triggers.
  Future<void> cancelAll();

  /// Cancel one notification by stable id (matches [ScheduledTrigger.id]).
  Future<void> cancel(int id);

  /// Schedule a single trigger. The implementation maps [trigger.kind] to a
  /// localised title / body that the user sees on their device.
  Future<void> schedule(ScheduledTrigger trigger);

  /// Currently-scheduled trigger ids (for diagnostics / testing).
  Future<List<int>> pendingIds();
}
