// Explicit DateTime args (e.g. DateTime(2026, 1, 1)) are clearer than
// relying on DateTime's silent defaults; suppress the lint for this file.
// ignore_for_file: avoid_redundant_argument_values

import 'package:flutter_test/flutter_test.dart';

import 'package:smart_farming_dss/core/notifications/fake_notification_gateway.dart';
import 'package:smart_farming_dss/core/notifications/notification_orchestrator.dart';
import 'package:smart_farming_dss/domain/dss/notification_scheduler.dart';
import 'package:smart_farming_dss/domain/entities/calendar_window.dart';
import 'package:smart_farming_dss/domain/entities/diary_entry.dart';
import 'package:smart_farming_dss/domain/entities/evaluation_event.dart';
import 'package:smart_farming_dss/domain/entities/farm.dart';
import 'package:smart_farming_dss/domain/entities/notification_log_entry.dart';
import 'package:smart_farming_dss/domain/repositories/app_settings_repository.dart';
import 'package:smart_farming_dss/domain/repositories/calendar_repository.dart';
import 'package:smart_farming_dss/domain/repositories/diary_repository.dart';
import 'package:smart_farming_dss/domain/repositories/farm_repository.dart';
import 'package:smart_farming_dss/domain/repositories/notifications_repository.dart';

class _FarmRepo implements FarmRepository {
  _FarmRepo(this._farms);
  final List<Farm> _farms;
  @override
  Future<List<Farm>> getAll() async => _farms;
  @override
  Future<Farm?> getById(int id) async {
    final matches = _farms.where((f) => f.id == id);
    return matches.isEmpty ? null : matches.first;
  }

  @override
  Future<Farm> create(Farm farm) async => farm;
  @override
  Future<void> update(Farm farm) async {}
  @override
  Future<void> delete(int id) async {}
}

class _DiaryRepo implements DiaryRepository {
  _DiaryRepo(this._byFarm);
  final Map<int, List<DiaryEntry>> _byFarm;
  @override
  Future<List<DiaryEntry>> forFarm(int farmId) async => _byFarm[farmId] ?? [];
  @override
  Future<DiaryEntry?> getById(int id) async => null;
  @override
  Future<DiaryEntry> create(DiaryEntry entry) async => entry;
  @override
  Future<void> update(DiaryEntry entry) async {}
  @override
  Future<void> delete(int id) async {}
}

class _CalendarRepo implements CalendarRepository {
  _CalendarRepo(this._byCrop);
  final Map<int, CalendarWindow> _byCrop;
  @override
  Future<CalendarWindow?> getForCrop(int cropId) async => _byCrop[cropId];
  @override
  Future<List<CalendarWindow>> getAllWithCompleteData() async =>
      _byCrop.values.toList();
}

class _NotifLogRepo implements NotificationsRepository {
  final List<NotificationLogEntry> records = [];
  int _nextId = 1;
  @override
  Future<List<NotificationLogEntry>> getAll() async => records;
  @override
  Future<int> recordScheduled({
    required int farmId,
    required String kind,
    required DateTime scheduledFor,
  }) async {
    final id = _nextId++;
    records.add(
      NotificationLogEntry(
        id: id,
        kind: kind,
        scheduledFor: scheduledFor,
        farmId: farmId,
      ),
    );
    return id;
  }

  @override
  Future<void> recordFired(int id) async {}
  @override
  Future<void> recordDismissed(int id) async {}
  @override
  Future<void> deleteAll() async => records.clear();
}

class _SettingsRepo implements AppSettingsRepository {
  _SettingsRepo({this.notificationsEnabled});
  final String? notificationsEnabled;
  @override
  Future<String?> get(String key) async {
    if (key == 'notifications_enabled') return notificationsEnabled;
    return null;
  }

  @override
  Future<void> set(String key, String? value) async {}
  @override
  Future<int?> getInt(String key) async => null;
  @override
  Future<void> setInt(String key, int? value) async {}
}

void main() {
  group('NotificationOrchestrator.replan', () {
    test('schedules one trigger per (crop, kind) and logs each', () async {
      final farm = Farm(
        id: 1,
        name: 'A',
        provinceId: 1,
        areaJerib: 1,
        soilTypeId: 1,
        createdAt: DateTime(2026, 1, 1),
      );
      final entry = DiaryEntry(
        id: 1,
        farmId: 1,
        cropId: 42,
        plantedOn: DateTime(2026, 1, 1),
      );
      const window = CalendarWindow(
        id: 42,
        cropId: 42,
        hasCompleteData: true,
        citationKey: 'mail_crop_calendar_1403',
        sowStart: CalendarPoint(week: 1, month: 6),
        sowEnd: CalendarPoint(week: 4, month: 6),
        harvestStart: CalendarPoint(week: 1, month: 9),
      );
      final gateway = FakeNotificationGateway();
      final notifLog = _NotifLogRepo();
      final orch = NotificationOrchestrator(
        gateway: gateway,
        farms: _FarmRepo([farm]),
        diary: _DiaryRepo({
          1: [entry],
        }),
        calendar: _CalendarRepo({42: window}),
        notificationsLog: notifLog,
        settings: _SettingsRepo(),
        now: () => DateTime(2026, 1, 1),
      );

      final triggers = await orch.replan();

      expect(gateway.initialised, isTrue);
      expect(gateway.clearedAll, isTrue);
      expect(triggers.length, 4);
      expect(triggers.map((t) => t.kind).toSet(), const {
        NotificationKind.sowOpensSoon,
        NotificationKind.sowOpensToday,
        NotificationKind.sowClosesSoon,
        NotificationKind.harvestStarts,
      });
      // Each trigger gets one notifications_log row.
      expect(notifLog.records, hasLength(4));
    });

    test('returns empty when notifications are disabled', () async {
      final gateway = FakeNotificationGateway();
      final orch = NotificationOrchestrator(
        gateway: gateway,
        farms: _FarmRepo([]),
        diary: _DiaryRepo({}),
        calendar: _CalendarRepo({}),
        notificationsLog: _NotifLogRepo(),
        settings: _SettingsRepo(notificationsEnabled: 'false'),
        now: () => DateTime(2026, 1, 1),
      );
      final triggers = await orch.replan();
      expect(triggers, isEmpty);
      // CancelAll still runs so previously-queued triggers go away.
      expect(gateway.clearedAll, isTrue);
    });

    test('skips farms with no diary entries', () async {
      final farm = Farm(
        id: 1,
        name: 'A',
        provinceId: 1,
        areaJerib: 1,
        soilTypeId: 1,
        createdAt: DateTime(2026, 1, 1),
      );
      final orch = NotificationOrchestrator(
        gateway: FakeNotificationGateway(),
        farms: _FarmRepo([farm]),
        diary: _DiaryRepo({}),
        calendar: _CalendarRepo({}),
        notificationsLog: _NotifLogRepo(),
        settings: _SettingsRepo(),
        now: () => DateTime(2026, 1, 1),
      );
      expect(await orch.replan(), isEmpty);
    });
  });

  // EvaluationEvent is referenced as an export sanity check so the test
  // file fails fast if the entity ever moves or renames.
  test('evaluation_event entity is still importable', () {
    final e = EvaluationEvent(
      id: 1,
      ts: DateTime(2026, 1, 1),
      eventType: 'foo',
      payloadJson: '{}',
    );
    expect(e.eventType, 'foo');
  });
}
