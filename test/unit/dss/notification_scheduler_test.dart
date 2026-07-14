// Explicit DateTime args (e.g. DateTime(2026, 1, 1)) are clearer than
// relying on DateTime's silent defaults; suppress the lint for this file.
// ignore_for_file: avoid_redundant_argument_values

import 'package:flutter_test/flutter_test.dart';

import 'package:smart_farming_dss/domain/dss/notification_scheduler.dart';
import 'package:smart_farming_dss/domain/entities/calendar_window.dart';
import 'package:smart_farming_dss/domain/entities/farm.dart';

Farm _farm() => Farm(
  id: 7,
  name: 'Demo',
  provinceId: 1,
  areaJerib: 5,
  soilTypeId: 2,
  createdAt: DateTime(2026, 1, 1),
);

CalendarWindow _window({
  int cropId = 1,
  CalendarPoint? sowStart,
  CalendarPoint? sowEnd,
  CalendarPoint? harvestStart,
  bool complete = true,
}) => CalendarWindow(
  id: cropId,
  cropId: cropId,
  hasCompleteData: complete,
  citationKey: 'mail_crop_calendar_1403',
  sowStart: sowStart,
  sowEnd: sowEnd,
  harvestStart: harvestStart,
);

void main() {
  group('NotificationScheduler.planFor', () {
    const scheduler = NotificationScheduler();

    test('emits 4 triggers when all calendar points are present', () {
      final triggers = scheduler.planFor(
        farm: _farm(),
        windows: [
          _window(
            sowStart: const CalendarPoint(week: 1, month: 6),
            sowEnd: const CalendarPoint(week: 4, month: 6),
            harvestStart: const CalendarPoint(week: 1, month: 9),
          ),
        ],
        today: DateTime(2026, 1, 1),
      );
      // The four scheduled kinds — all must be present.
      final kinds = triggers.map((t) => t.kind).toSet();
      expect(kinds, contains(NotificationKind.sowOpensSoon));
      expect(kinds, contains(NotificationKind.sowOpensToday));
      expect(kinds, contains(NotificationKind.sowClosesSoon));
      expect(kinds, contains(NotificationKind.harvestStarts));
      // Stable ids must be unique across the four kinds.
      expect(triggers.map((t) => t.id).toSet().length, triggers.length);
    });

    test('drops triggers in the past', () {
      final triggers = scheduler.planFor(
        farm: _farm(),
        windows: [
          _window(
            sowStart: const CalendarPoint(week: 1, month: 1),
            sowEnd: const CalendarPoint(week: 1, month: 2),
          ),
        ],
        // "Today" already past the sow_end → all triggers in the past.
        today: DateTime(2026, 6, 1),
      );
      expect(triggers, isEmpty);
    });

    test('skips windows missing data', () {
      final triggers = scheduler.planFor(
        farm: _farm(),
        windows: [_window(complete: false)],
        today: DateTime(2026, 1, 1),
      );
      expect(triggers, isEmpty);
    });

    test('emits sow-opens-soon 7 days before sow-opens-today', () {
      final triggers = scheduler.planFor(
        farm: _farm(),
        windows: [
          _window(
            sowStart: const CalendarPoint(week: 1, month: 6),
            sowEnd: const CalendarPoint(week: 4, month: 6),
          ),
        ],
        today: DateTime(2026, 1, 1),
      );
      final byKind = {for (final t in triggers) t.kind: t};
      final soon = byKind[NotificationKind.sowOpensSoon];
      final today = byKind[NotificationKind.sowOpensToday];
      expect(today, isNotNull);
      expect(soon, isNotNull);
      expect(today!.fireAt.difference(soon!.fireAt).inDays, 7);
    });
  });
}
