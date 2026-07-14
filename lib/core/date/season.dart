/// One of the four meteorological seasons, derived from the
/// Solar Hijri calendar months used throughout the app.
enum Season { spring, summer, autumn, winter }

class SeasonHelper {
  const SeasonHelper._();

  /// Map a Solar-Hijri month (1..12) to its meteorological season.
  /// Months 1..3 are Hamal/Sawr/Jawza (spring), 4..6 summer, 7..9
  /// autumn, 10..12 winter — matching the convention in Afghan
  /// agricultural extension materials.
  static Season fromSolarHijriMonth(int month) {
    if (month < 1 || month > 12) {
      throw RangeError.range(month, 1, 12, 'month');
    }
    if (month <= 3) return Season.spring;
    if (month <= 6) return Season.summer;
    if (month <= 9) return Season.autumn;
    return Season.winter;
  }
}
