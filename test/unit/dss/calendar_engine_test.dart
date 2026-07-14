import 'package:flutter_test/flutter_test.dart';

import 'package:smart_farming_dss/domain/dss/calendar_engine.dart';
import 'package:smart_farming_dss/domain/dss/calendar_status.dart';
import 'package:smart_farming_dss/domain/dss/solar_hijri_date.dart';
import 'package:smart_farming_dss/domain/entities/calendar_window.dart';

CalendarWindow _wheatWindow() => const CalendarWindow(
  id: 1,
  cropId: 1,
  hasCompleteData: true,
  citationKey: 'mail_crop_calendar_1403',
  // Sow late حمل (month 1) week 4 → late ثور (month 2) week 4
  sowStart: CalendarPoint(week: 4, month: 1),
  sowEnd: CalendarPoint(week: 4, month: 2),
  harvestStart: CalendarPoint(week: 1, month: 5),
  harvestEnd: CalendarPoint(week: 4, month: 5),
);

void main() {
  group('CalendarEngine.evaluate', () {
    test('returns noData when window is null', () {
      final r = CalendarEngine.evaluate(window: null, today: null);
      expect(r.calendar.status, CalendarStatus.noData);
      expect(r.warnings.single.code, 'noCalendarData');
    });

    test('returns noData when hasCompleteData is false', () {
      const incomplete = CalendarWindow(
        id: 2,
        cropId: 2,
        hasCompleteData: false,
        citationKey: 'mail_crop_calendar_1403',
      );
      final r = CalendarEngine.evaluate(
        window: incomplete,
        today: const SolarHijriDate(year: 1404, month: 1, day: 1),
      );
      expect(r.calendar.status, CalendarStatus.noData);
    });

    test('beforeWindow with positive daysUntilSowOpens', () {
      final r = CalendarEngine.evaluate(
        window: _wheatWindow(),
        today: const SolarHijriDate(year: 1404, month: 1, day: 1),
      );
      expect(r.calendar.status, CalendarStatus.beforeWindow);
      expect(r.calendar.daysUntilSowOpens, isNotNull);
      expect(r.calendar.daysUntilSowOpens! > 0, isTrue);
    });

    test('windowOpen mid-window', () {
      // sowStart = month 1 week 4; sowEnd = month 2 week 4. Today inside.
      final r = CalendarEngine.evaluate(
        window: _wheatWindow(),
        today: const SolarHijriDate(year: 1404, month: 2, day: 1),
      );
      expect(r.calendar.status, CalendarStatus.windowOpen);
      expect(r.calendar.daysUntilSowOpens! <= 0, isTrue);
      expect(r.calendar.daysUntilSowCloses! > 0, isTrue);
    });

    test('windowClosing in final week', () {
      // Day 22..28 of month 2 → weekOfMonth = 4 = sowEnd week.
      final r = CalendarEngine.evaluate(
        window: _wheatWindow(),
        today: const SolarHijriDate(year: 1404, month: 2, day: 25),
      );
      expect(r.calendar.status, CalendarStatus.windowClosing);
      expect(r.calendar.daysUntilSowCloses, 0);
    });

    test('windowClosedUntilNextYear past sowEnd', () {
      final r = CalendarEngine.evaluate(
        window: _wheatWindow(),
        today: const SolarHijriDate(year: 1404, month: 4, day: 1),
      );
      expect(r.calendar.status, CalendarStatus.windowClosedUntilNextYear);
      expect(r.calendar.daysUntilSowOpens, isNull);
    });

    test('daysUntilHarvestStart computed when harvestStart present', () {
      final r = CalendarEngine.evaluate(
        window: _wheatWindow(),
        today: const SolarHijriDate(year: 1404, month: 1, day: 1),
      );
      expect(r.calendar.daysUntilHarvestStart, isNotNull);
      expect(r.calendar.daysUntilHarvestStart! > 0, isTrue);
    });

    test('null today emits no-today warning', () {
      final r = CalendarEngine.evaluate(window: _wheatWindow(), today: null);
      expect(r.warnings.single.code, 'noTodayProvided');
    });
  });

  group('SolarHijriDate', () {
    test('weekOfMonth grouping', () {
      expect(const SolarHijriDate(year: 1404, month: 1, day: 1).weekOfMonth, 1);
      expect(const SolarHijriDate(year: 1404, month: 1, day: 7).weekOfMonth, 1);
      expect(const SolarHijriDate(year: 1404, month: 1, day: 8).weekOfMonth, 2);
      expect(
        const SolarHijriDate(year: 1404, month: 1, day: 28).weekOfMonth,
        4,
      );
      expect(
        const SolarHijriDate(year: 1404, month: 1, day: 29).weekOfMonth,
        5,
      );
    });

    test('weeksBetween is symmetric', () {
      final a = SolarHijriDate.weeksBetween(
        fromMonth: 1,
        fromWeek: 1,
        toMonth: 3,
        toWeek: 2,
      );
      final b = SolarHijriDate.weeksBetween(
        fromMonth: 3,
        fromWeek: 2,
        toMonth: 1,
        toWeek: 1,
      );
      expect(a, -b);
    });
  });
}
