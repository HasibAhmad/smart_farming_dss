// `init` doc references the app's main.dart bootstrap which lives outside
// this file's scope; suppress the comment_references lint accordingly.
// ignore_for_file: comment_references

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:smart_farming_dss/core/notifications/notification_gateway.dart';
import 'package:smart_farming_dss/domain/dss/notification_scheduler.dart';
import 'package:timezone/timezone.dart' as tz;

/// Resolves trigger metadata to localised user-facing copy. Lives outside
/// the gateway so the platform layer doesn't depend on AppL10n (the gateway
/// is constructed before any BuildContext exists at app launch).
class NotificationCopyResolver {
  const NotificationCopyResolver({required this.titles, required this.bodies});
  final Map<NotificationKind, String> titles;
  final Map<NotificationKind, String> bodies;
}

/// Production gateway. Wraps `flutter_local_notifications` and the
/// `timezone` package so that scheduling produces real on-device alerts
/// (CLAUDE.md §7.1).
///
/// `tz.initializeTimeZones()` and `tz.setLocalLocation(...)` must be called
/// during app launch before [init] runs (see `main.dart`). Tests use the
/// in-memory [FakeNotificationGateway] instead.
class LocalNotificationGateway implements NotificationGateway {
  LocalNotificationGateway({required this.copy});

  final NotificationCopyResolver copy;
  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();
  bool _initialised = false;

  static const String _channelId = 'planting-reminders';
  static const String _channelName = 'Planting reminders';
  static const String _channelDesc =
      'Sowing-window opens, closes, and harvest reminders.';

  @override
  Future<void> init() async {
    if (_initialised) return;
    const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosInit = DarwinInitializationSettings();
    await _plugin.initialize(
      const InitializationSettings(android: androidInit, iOS: iosInit),
    );
    _initialised = true;
  }

  @override
  Future<void> cancelAll() => _plugin.cancelAll();

  @override
  Future<void> cancel(int id) => _plugin.cancel(id);

  @override
  Future<void> schedule(ScheduledTrigger trigger) async {
    final title = copy.titles[trigger.kind] ?? '';
    final body = copy.bodies[trigger.kind] ?? '';
    final when = tz.TZDateTime.from(trigger.fireAt, tz.local);
    await _plugin.zonedSchedule(
      trigger.id,
      title,
      body,
      when,
      const NotificationDetails(
        android: AndroidNotificationDetails(
          _channelId,
          _channelName,
          channelDescription: _channelDesc,
          importance: Importance.high,
          priority: Priority.high,
        ),
        iOS: DarwinNotificationDetails(),
      ),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
    );
  }

  @override
  Future<List<int>> pendingIds() async {
    final pending = await _plugin.pendingNotificationRequests();
    return pending.map((p) => p.id).toList();
  }
}
