/// Pure-Dart Solar Hijri date used by the DSS engines.
///
/// Engines avoid pulling in `shamsi_date` directly so that the domain layer
/// stays dependency-free. The conversion `DateTime ↔ SolarHijriDate` lives
/// in `lib/core/date/`; engines accept this value type as input.
///
/// `weekOfMonth` follows the convention `((day - 1) ~/ 7) + 1`, matching the
/// MAIL crop-calendar source rows where week numbers run 1..5 inside each
/// 30/31-day Solar Hijri month.
class SolarHijriDate {
  const SolarHijriDate({
    required this.year,
    required this.month,
    required this.day,
  }) : assert(month >= 1 && month <= 12, 'month must be 1..12'),
       assert(day >= 1 && day <= 31, 'day must be 1..31');

  final int year;
  final int month; // 1..12 (1 = حمل)
  final int day; // 1..31

  int get weekOfMonth => ((day - 1) ~/ 7) + 1;

  /// Linear position-in-year used for window comparisons. Each Solar Hijri
  /// month is treated as 5 ordinal "weeks" so the value is monotonically
  /// increasing within a year regardless of the actual day count.
  int get yearPositionWeeks => (month - 1) * 5 + (weekOfMonth - 1);

  /// 1-based day-of-year using actual Solar Hijri month lengths (months
  /// 1..6 = 31 days, 7..11 = 30 days, 12 = 29). Leap-year off-by-one in
  /// month 12 is irrelevant for daily-rotation indexing (the only caller).
  int get dayOfYear {
    const cumulative = <int>[
      0, // before month 1
      31, // after month 1
      62, // 2
      93, // 3
      124, // 4
      155, // 5
      186, // 6
      216, // 7
      246, // 8
      276, // 9
      306, // 10
      336, // 11
    ];
    return cumulative[month - 1] + day;
  }

  static int weeksBetween({
    required int fromMonth,
    required int fromWeek,
    required int toMonth,
    required int toWeek,
  }) {
    final fromPos = (fromMonth - 1) * 5 + (fromWeek - 1);
    final toPos = (toMonth - 1) * 5 + (toWeek - 1);
    return toPos - fromPos;
  }

  @override
  String toString() => 'SolarHijriDate($year/$month/$day)';
}
