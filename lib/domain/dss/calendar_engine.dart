import 'package:smart_farming_dss/domain/dss/calendar_status.dart';
import 'package:smart_farming_dss/domain/dss/citation.dart';
import 'package:smart_farming_dss/domain/dss/recommendation.dart';
import 'package:smart_farming_dss/domain/dss/recommendation_warning.dart';
import 'package:smart_farming_dss/domain/dss/solar_hijri_date.dart';
import 'package:smart_farming_dss/domain/entities/calendar_window.dart';

/// Bundled output of [CalendarEngine.evaluate].
class CalendarEngineResult {
  const CalendarEngineResult({
    required this.calendar,
    required this.warnings,
    required this.citations,
  });

  final CalendarBlock calendar;
  final List<RecommendationWarning> warnings;
  final List<Citation> citations;
}

/// Decides whether the sowing window for a crop is open right now and how
/// many days remain until the next event.
///
/// Day arithmetic uses a coarse "5 weeks per Solar Hijri month × 7 days per
/// week" approximation — sufficient for "in about N days" UX copy. Real
/// Solar Hijri month lengths (29–31 days) are not used because the source
/// data only specifies week-of-month, not day-of-month.
class CalendarEngine {
  const CalendarEngine();

  static const int _daysPerWeek = 7;

  static CalendarEngineResult evaluate({
    required CalendarWindow? window,
    required SolarHijriDate? today,
    String calendarCitationKey = 'mail_crop_calendar_1403',
  }) {
    if (window == null || !window.hasCompleteData) {
      return CalendarEngineResult(
        calendar: CalendarBlock(status: CalendarStatus.noData, source: window),
        warnings: const [
          RecommendationWarning(
            code: 'noCalendarData',
            messageKey: 'warningNoCalendarData',
            severity: WarningSeverity.info,
          ),
        ],
        citations: const [],
      );
    }

    final sowStart = window.sowStart;
    final sowEnd = window.sowEnd;
    final harvestStart = window.harvestStart;

    if (sowStart == null || sowEnd == null) {
      return CalendarEngineResult(
        calendar: CalendarBlock(status: CalendarStatus.noData, source: window),
        warnings: const [
          RecommendationWarning(
            code: 'noCalendarData',
            messageKey: 'warningNoCalendarData',
            severity: WarningSeverity.info,
          ),
        ],
        citations: [Citation(key: calendarCitationKey)],
      );
    }

    if (today == null) {
      // Status reflects the data we have but no "days until" can be computed.
      return CalendarEngineResult(
        calendar: CalendarBlock(
          status: CalendarStatus.windowOpen, // best-effort placeholder
          source: window,
        ),
        warnings: const [
          RecommendationWarning(
            code: 'noTodayProvided',
            messageKey: 'warningNoTodayProvided',
            severity: WarningSeverity.info,
          ),
        ],
        citations: [Citation(key: calendarCitationKey)],
      );
    }

    final todayPos = today.yearPositionWeeks;
    final sowStartPos = (sowStart.month - 1) * 5 + (sowStart.week - 1);
    final sowEndPos = (sowEnd.month - 1) * 5 + (sowEnd.week - 1);

    CalendarStatus status;
    int? daysUntilOpen;
    int? daysUntilClose;

    if (todayPos < sowStartPos) {
      status = CalendarStatus.beforeWindow;
      daysUntilOpen = (sowStartPos - todayPos) * _daysPerWeek;
      daysUntilClose = (sowEndPos - todayPos) * _daysPerWeek;
    } else if (todayPos > sowEndPos) {
      status = CalendarStatus.windowClosedUntilNextYear;
      daysUntilOpen = null;
      daysUntilClose = null;
    } else {
      // Inside the window. Final week → "closing".
      status = todayPos == sowEndPos
          ? CalendarStatus.windowClosing
          : CalendarStatus.windowOpen;
      daysUntilOpen = (sowStartPos - todayPos) * _daysPerWeek; // ≤ 0
      daysUntilClose = (sowEndPos - todayPos) * _daysPerWeek; // ≥ 0
    }

    int? daysUntilHarvest;
    if (harvestStart != null) {
      final harvestPos = (harvestStart.month - 1) * 5 + (harvestStart.week - 1);
      daysUntilHarvest = (harvestPos - todayPos) * _daysPerWeek;
    }

    return CalendarEngineResult(
      calendar: CalendarBlock(
        status: status,
        source: window,
        daysUntilSowOpens: daysUntilOpen,
        daysUntilSowCloses: daysUntilClose,
        daysUntilHarvestStart: daysUntilHarvest,
      ),
      warnings: const [],
      citations: [Citation(key: calendarCitationKey)],
    );
  }
}
