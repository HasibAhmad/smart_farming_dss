import 'package:smart_farming_dss/core/notifications/notification_gateway.dart';
import 'package:smart_farming_dss/domain/dss/notification_scheduler.dart';
import 'package:smart_farming_dss/domain/entities/calendar_window.dart';
import 'package:smart_farming_dss/domain/repositories/app_settings_repository.dart';
import 'package:smart_farming_dss/domain/repositories/calendar_repository.dart';
import 'package:smart_farming_dss/domain/repositories/diary_repository.dart';
import 'package:smart_farming_dss/domain/repositories/farm_repository.dart';
import 'package:smart_farming_dss/domain/repositories/notifications_repository.dart';

/// Orchestrates re-planning the device's notification queue from the
/// current farm + diary state. Called on app launch and any time a farm
/// or diary entry is created / updated / deleted. Cancels everything
/// previously scheduled before re-issuing so the queue stays in sync.
///
/// Pure orchestration — knows nothing about the platform. The injected
/// [NotificationGateway] is the seam: production wires
/// `LocalNotificationGateway`, tests wire `FakeNotificationGateway`.
class NotificationOrchestrator {
  NotificationOrchestrator({
    required this.gateway,
    required this.farms,
    required this.diary,
    required this.calendar,
    required this.notificationsLog,
    required this.settings,
    this.scheduler = const NotificationScheduler(),
    this.now,
  });

  final NotificationGateway gateway;
  final FarmRepository farms;
  final DiaryRepository diary;
  final CalendarRepository calendar;
  final NotificationsRepository notificationsLog;
  final AppSettingsRepository settings;
  final NotificationScheduler scheduler;
  final DateTime Function()? now;

  /// Settings key (mirror of `notificationsEnabledKey` in Settings screen).
  /// Duplicated here so this orchestrator stays free of UI imports.
  static const String _enabledKey = 'notifications_enabled';

  /// Schedule the four standard reminder triggers (CLAUDE.md §7.1) for a
  /// single (farm, crop) pair without disturbing the rest of the queue.
  /// Used by the Fertilizer Planner's "Schedule reminders" action: the
  /// user wants alerts for *this* plan only, not a full re-plan of every
  /// farm's diary.
  ///
  /// Returns the triggers that were scheduled. Returns an empty list
  /// when notifications are globally disabled, the farm is missing, or
  /// the crop has no calendar window in the bundled DB.
  Future<List<ScheduledTrigger>> scheduleForCropOnFarm({
    required int farmId,
    required int cropId,
  }) async {
    await gateway.init();

    final enabledRaw = await settings.get(_enabledKey);
    final enabled = enabledRaw == null || enabledRaw == 'true';
    if (!enabled) return const [];

    final farm = await farms.getById(farmId);
    if (farm == null) return const [];

    final window = await calendar.getForCrop(cropId);
    if (window == null || !window.hasCompleteData) return const [];

    final today = (now ?? DateTime.now)();
    final triggers = scheduler.planFor(
      farm: farm,
      windows: [window],
      today: today,
    );
    for (final trigger in triggers) {
      await gateway.schedule(trigger);
      await notificationsLog.recordScheduled(
        kind: trigger.kind.name,
        scheduledFor: trigger.fireAt,
        farmId: trigger.farmId,
      );
    }
    return triggers;
  }

  /// Re-plan from scratch: cancel every pending trigger, then schedule a
  /// fresh set based on the union of crops in each farm's diary entries.
  /// Returns the list of triggers that were actually scheduled.
  Future<List<ScheduledTrigger>> replan() async {
    await gateway.init();
    await gateway.cancelAll();

    // Honour the user's master notifications switch (default ON).
    final enabledRaw = await settings.get(_enabledKey);
    final enabled = enabledRaw == null || enabledRaw == 'true';
    if (!enabled) return const [];

    final today = (now ?? DateTime.now)();
    final allFarms = await farms.getAll();
    final out = <ScheduledTrigger>[];

    for (final farm in allFarms) {
      final entries = await diary.forFarm(farm.id);
      final cropIds = entries.map((e) => e.cropId).toSet();
      if (cropIds.isEmpty) continue;

      final windows = <CalendarWindow>[];
      for (final cropId in cropIds) {
        final w = await calendar.getForCrop(cropId);
        if (w != null) windows.add(w);
      }
      if (windows.isEmpty) continue;

      final triggers = scheduler.planFor(
        farm: farm,
        windows: windows,
        today: today,
      );
      for (final trigger in triggers) {
        await gateway.schedule(trigger);
        await notificationsLog.recordScheduled(
          kind: trigger.kind.name,
          scheduledFor: trigger.fireAt,
          farmId: trigger.farmId,
        );
      }
      out.addAll(triggers);
    }

    return out;
  }
}
