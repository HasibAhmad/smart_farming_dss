import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smart_farming_dss/core/date/solar_hijri_adapter.dart';
import 'package:smart_farming_dss/domain/dss/solar_hijri_date.dart';

/// Source of "today" used by the Today screen and by the Calendar engine
/// when invoked from the UI. Overridable from tests so widget/golden tests
/// can pin a deterministic date instead of leaking the wall clock into the
/// snapshot.
final todayProvider = Provider<SolarHijriDate>((ref) {
  return SolarHijriAdapter.today();
});
