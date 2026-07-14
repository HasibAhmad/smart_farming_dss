// Test-only doc references the production class; suppress the lint.
// ignore_for_file: comment_references

import 'package:smart_farming_dss/core/notifications/notification_gateway.dart';
import 'package:smart_farming_dss/domain/dss/notification_scheduler.dart';

/// In-memory gateway used by tests and by the no-permissions case (e.g.
/// app launched on the desktop binary). Records every call so tests can
/// assert that the orchestrator scheduled what it was supposed to.
class FakeNotificationGateway implements NotificationGateway {
  final List<ScheduledTrigger> scheduled = <ScheduledTrigger>[];
  final List<int> cancelled = <int>[];
  bool initialised = false;
  bool clearedAll = false;

  @override
  Future<void> init() async {
    initialised = true;
  }

  @override
  Future<void> cancelAll() async {
    cancelled.addAll(scheduled.map((t) => t.id));
    scheduled.clear();
    clearedAll = true;
  }

  @override
  Future<void> cancel(int id) async {
    scheduled.removeWhere((t) => t.id == id);
    cancelled.add(id);
  }

  @override
  Future<void> schedule(ScheduledTrigger trigger) async {
    scheduled
      ..removeWhere((t) => t.id == trigger.id)
      ..add(trigger);
  }

  @override
  Future<List<int>> pendingIds() async =>
      scheduled.map((t) => t.id).toList(growable: false);
}
