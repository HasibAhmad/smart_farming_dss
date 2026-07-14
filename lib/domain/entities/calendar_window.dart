import 'package:freezed_annotation/freezed_annotation.dart';

part 'calendar_window.freezed.dart';

/// A sowing or harvest window expressed in Solar Hijri week-of-month +
/// month number (1=حمل … 12=حوت). Stored as nullable ints because some
/// crops have incomplete calendar entries in the MAIL data.
@freezed
abstract class CalendarPoint with _$CalendarPoint {
  const factory CalendarPoint({required int week, required int month}) =
      _CalendarPoint;
}

@freezed
abstract class CalendarWindow with _$CalendarWindow {
  const factory CalendarWindow({
    required int id,
    required int cropId,
    required bool hasCompleteData,
    required String citationKey,
    CalendarPoint? sowStart,
    CalendarPoint? sowEnd,
    CalendarPoint? harvestStart,
    CalendarPoint? harvestEnd,
  }) = _CalendarWindow;
}
