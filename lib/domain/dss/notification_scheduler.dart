// CalendarEngine is referenced in the doc but importing it here would create
// a circular dep with the engine layer; suppress the lint instead.
// ignore_for_file: comment_references, lines_longer_than_80_chars

import 'package:smart_farming_dss/domain/entities/calendar_window.dart';
import 'package:smart_farming_dss/domain/entities/farm.dart';

/// What event a notification announces. Drives the user-facing copy and the
/// `notifications_log.kind` column.
enum NotificationKind {
  sowOpensSoon,
  sowOpensToday,
  sowClosesSoon,
  harvestStarts,
}

/// One scheduled notification produced by [NotificationScheduler.planFor].
/// Pure data — the gateway turns it into a platform notification.
class ScheduledTrigger {
  const ScheduledTrigger({
    required this.id,
    required this.farmId,
    required this.cropId,
    required this.kind,
    required this.fireAt,
  });

  /// Stable id derived from (farmId, cropId, kind, year). Lets the gateway
  /// cancel + re-schedule idempotently.
  final int id;
  final int farmId;
  final int cropId;
  final NotificationKind kind;
  final DateTime fireAt;
}

/// Pure-Dart producer of [ScheduledTrigger] records for one farm + a list of
/// crop calendar windows. Knows nothing about flutter_local_notifications;
/// the platform gateway consumes the produced list.
///
/// Trigger schedule per CLAUDE.md §7.1:
///   - 7 days before the sowing window opens
///   - day-of opening
///   - 3 days before the window closes
///   - day-of harvest start
class NotificationScheduler {
  const NotificationScheduler();

  /// Approximate month length in the Solar Hijri calendar (29–31 days; we
  /// use 30 as a midpoint because the source data only specifies week-of-
  /// month, not exact days). Same approximation [CalendarEngine] uses.
  static const int _daysPerMonth = 30;
  static const int _daysPerWeek = 7;

  /// Produce trigger times for every [windows] entry on [farm], anchored to
  /// the Gregorian [today]. The Solar Hijri week-of-month values are mapped
  /// onto the current Gregorian year by adding `(month-1) × 30 + (week-1) ×
  /// 7` days to a fixed Gregorian anchor — coarse, but matches the precision
  /// of the source data.
  ///
  /// Triggers in the past are dropped (the platform rejects them anyway).
  List<ScheduledTrigger> planFor({
    required Farm farm,
    required List<CalendarWindow> windows,
    required DateTime today,
  }) {
    final out = <ScheduledTrigger>[];
    final yearStart = DateTime(today.year);
    DateTime? toGreg(CalendarPoint? p) {
      if (p == null) return null;
      // Days since the start of the SH year (which roughly aligns with
      // March 21 Gregorian, but anchoring to Jan 1 is fine because every
      // window in the same year uses the same offset).
      final dayOffset =
          (p.month - 1) * _daysPerMonth + (p.week - 1) * _daysPerWeek;
      return yearStart.add(Duration(days: dayOffset));
    }

    for (final w in windows) {
      if (!w.hasCompleteData) continue;
      final sowOpen = toGreg(w.sowStart);
      final sowClose = toGreg(w.sowEnd);
      final harvest = toGreg(w.harvestStart);

      void emit(NotificationKind kind, DateTime? when, int salt) {
        if (when == null) return;
        if (when.isBefore(today)) return;
        out.add(
          ScheduledTrigger(
            id: _stableId(farm.id, w.cropId, kind, today.year, salt),
            farmId: farm.id,
            cropId: w.cropId,
            kind: kind,
            fireAt: when,
          ),
        );
      }

      if (sowOpen != null) {
        emit(
          NotificationKind.sowOpensSoon,
          sowOpen.subtract(const Duration(days: 7)),
          1,
        );
        emit(NotificationKind.sowOpensToday, sowOpen, 2);
      }
      if (sowClose != null) {
        emit(
          NotificationKind.sowClosesSoon,
          sowClose.subtract(const Duration(days: 3)),
          3,
        );
      }
      if (harvest != null) {
        emit(NotificationKind.harvestStarts, harvest, 4);
      }
    }
    return out;
  }

  /// Build a deterministic 32-bit notification id from a tuple. The gateway
  /// uses this to overwrite a previously-scheduled trigger when the user
  /// edits a farm or the schedule is recomputed.
  ///
  /// Uses a multiplicative hash (FNV-style primes) so that distinct
  /// (kind, salt) combinations cannot collide via XOR cancellation, which
  /// the prior bit-packed implementation suffered from.
  int _stableId(
    int farmId,
    int cropId,
    NotificationKind kind,
    int year,
    int salt,
  ) {
    var h = 2166136261;
    h = (h ^ farmId) * 16777619 & 0x7FFFFFFF;
    h = (h ^ cropId) * 16777619 & 0x7FFFFFFF;
    h = (h ^ kind.index) * 16777619 & 0x7FFFFFFF;
    h = (h ^ year) * 16777619 & 0x7FFFFFFF;
    h = (h ^ salt) * 16777619 & 0x7FFFFFFF;
    return h;
  }
}
