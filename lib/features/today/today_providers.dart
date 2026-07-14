import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:smart_farming_dss/app/providers.dart';
import 'package:smart_farming_dss/core/date/today_provider.dart';
import 'package:smart_farming_dss/domain/dss/calendar_engine.dart';
import 'package:smart_farming_dss/domain/dss/calendar_status.dart';
import 'package:smart_farming_dss/domain/entities/calendar_window.dart';
import 'package:smart_farming_dss/domain/entities/crop.dart';
import 'package:smart_farming_dss/domain/entities/diary_entry.dart';
import 'package:smart_farming_dss/features/today/active_farm_provider.dart';

/// One row in the "What can I plant this week?" block — a crop whose sowing
/// window is currently open (or closing). The status comes from
/// [CalendarEngine] so the same wording the planner uses surfaces here.
class PlantNowEntry {
  const PlantNowEntry({
    required this.crop,
    required this.window,
    required this.status,
    this.daysUntilSowCloses,
  });

  final Crop crop;
  final CalendarWindow window;
  final CalendarStatus status;
  final int? daysUntilSowCloses;
}

/// Crops whose sowing window is open *right now* per
/// [CalendarEngine.evaluate]. Sorted: still-opening first, then closing.
///
/// Phase 8 deliberately does not filter by the active farm's climate zone:
/// the bundled `crop_calendar` table is national in scope, not zoned. A
/// climate-aware filter is a Phase 9+ refinement once the agronomic-table
/// per-zone sow-date columns are joined in.
final plantThisWeekProvider = FutureProvider<List<PlantNowEntry>>((ref) async {
  final today = ref.watch(todayProvider);
  final calendarRepo = ref.watch(calendarRepositoryProvider);
  final cropRepo = ref.watch(cropRepositoryProvider);

  final windows = await calendarRepo.getAllWithCompleteData();
  if (windows.isEmpty) return const [];

  final crops = {for (final c in await cropRepo.getAll()) c.id: c};

  final entries = <PlantNowEntry>[];
  for (final window in windows) {
    final result = CalendarEngine.evaluate(window: window, today: today);
    final status = result.calendar.status;
    if (status == CalendarStatus.windowOpen ||
        status == CalendarStatus.windowClosing) {
      final crop = crops[window.cropId];
      if (crop == null) continue;
      entries.add(
        PlantNowEntry(
          crop: crop,
          window: window,
          status: status,
          daysUntilSowCloses: result.calendar.daysUntilSowCloses,
        ),
      );
    }
  }

  entries.sort((a, b) {
    // windowOpen (more time left) first; within a status, sort by name.
    final byStatus = a.status.index.compareTo(b.status.index);
    if (byStatus != 0) return byStatus;
    return a.crop.canonicalDari.compareTo(b.crop.canonicalDari);
  });
  return entries;
});

/// One upcoming planting / harvest event for a crop the user has logged in
/// the active farm's diary.
class UpcomingEvent {
  const UpcomingEvent({
    required this.crop,
    required this.kind,
    required this.daysAway,
  });

  final Crop crop;
  final UpcomingEventKind kind;

  /// Days from "today" — non-negative.
  final int daysAway;
}

enum UpcomingEventKind { plantingWindowOpens, plantingWindowCloses, harvest }

/// Upcoming plant/harvest events in the next 14 days for the active farm.
/// Returns an empty list when there is no active farm or no diary entries
/// on it.
final upcomingEventsProvider = FutureProvider<List<UpcomingEvent>>((ref) async {
  const horizonDays = 14;
  final farm = await ref.watch(activeFarmProvider.future);
  if (farm == null) return const [];

  final diaryRepo = ref.watch(diaryRepositoryProvider);
  final entries = await diaryRepo.forFarm(farm.id);
  if (entries.isEmpty) return const [];

  final today = ref.watch(todayProvider);
  final calendarRepo = ref.watch(calendarRepositoryProvider);
  final cropRepo = ref.watch(cropRepositoryProvider);

  final out = <UpcomingEvent>[];
  for (final entry in entries) {
    final crop = await cropRepo.getById(entry.cropId);
    if (crop == null) continue;
    final window = await calendarRepo.getForCrop(entry.cropId);
    if (window == null || !window.hasCompleteData) continue;

    final result = CalendarEngine.evaluate(window: window, today: today);
    final cal = result.calendar;

    void add(int? days, UpcomingEventKind kind) {
      if (days == null) return;
      if (days < 0 || days > horizonDays) return;
      out.add(UpcomingEvent(crop: crop, kind: kind, daysAway: days));
    }

    add(cal.daysUntilSowOpens, UpcomingEventKind.plantingWindowOpens);
    add(cal.daysUntilSowCloses, UpcomingEventKind.plantingWindowCloses);
    add(cal.daysUntilHarvestStart, UpcomingEventKind.harvest);
  }

  out.sort((a, b) => a.daysAway.compareTo(b.daysAway));
  return out;
});

/// One row in the "Recent activity" block — a diary entry the user
/// logged on the active farm, paired with the resolved crop so the
/// row can render a name + emblem without an extra repository call.
class RecentDiaryRow {
  const RecentDiaryRow({required this.entry, required this.crop});
  final DiaryEntry entry;
  final Crop crop;
}

/// Latest diary entries for the active farm, newest first, capped at 3.
/// Returns an empty list when there's no active farm or no entries.
final recentDiaryEntriesProvider = FutureProvider<List<RecentDiaryRow>>((
  ref,
) async {
  final farm = await ref.watch(activeFarmProvider.future);
  if (farm == null) return const [];
  final entries = await ref.watch(diaryRepositoryProvider).forFarm(farm.id);
  if (entries.isEmpty) return const [];
  final sorted = [...entries]
    ..sort((a, b) => b.plantedOn.compareTo(a.plantedOn));
  final cropRepo = ref.watch(cropRepositoryProvider);
  final out = <RecentDiaryRow>[];
  for (final e in sorted.take(3)) {
    final crop = await cropRepo.getById(e.cropId);
    if (crop == null) continue;
    out.add(RecentDiaryRow(entry: e, crop: crop));
  }
  return out;
});

/// One rotating tip per day, sourced from the bundled
/// `rotation_principles` table (CLAUDE.md §3.6). The index is the
/// Solar Hijri day-of-year so the tip changes every day and the
/// rotation cycle matches the principle pool size.
///
/// Returns `null` when the table is empty — the widget then falls
/// back to the original placeholder tip pool so the block is never
/// blank on a malformed DB.
final tipOfTheDayProvider = FutureProvider<int?>((ref) async {
  final today = ref.watch(todayProvider);
  final repo = ref.watch(rotationRepositoryProvider);
  final principles = await repo.getAllPrinciples();
  if (principles.isEmpty) return null;
  final principle = principles[today.dayOfYear % principles.length];
  return principle.id;
});

/// Fallback tip ARB keys used only when `rotation_principles` is empty
/// (e.g. broken DB seed). Indexed by day-of-year for daily rotation.
const fallbackTipKeys = <String>[
  'tipRotateLegumes',
  'tipObserveSoilColor',
  'tipMulchAgainstHeat',
  'tipDeepBeforeShallow',
  'tipDoNotPlantSameFamily',
];
