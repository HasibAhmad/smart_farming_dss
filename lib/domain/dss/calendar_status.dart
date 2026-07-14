/// Sowing-window status returned by the calendar engine.
///
/// The engine compares "today" (Solar Hijri) against the crop's sow window;
/// harvest timing is reported separately as informational data.
enum CalendarStatus {
  /// Today is before this year's sow window opens.
  beforeWindow,

  /// Today is inside the sow window with more than one week remaining.
  windowOpen,

  /// Today is in the final week of the sow window.
  windowClosing,

  /// Today is past this year's sow window; next opportunity is next year.
  windowClosedUntilNextYear,

  /// Crop has no calendar data — nothing can be said about timing.
  noData,
}
