import 'package:smart_farming_dss/domain/entities/agronomic_guideline.dart';

// CLAUDE.md mandates an abstract repository per data-source boundary even
// when the current API surface is a single method; the interface will grow as
// later phases add per-zone lookups and bulk fetches.
// ignore_for_file: one_member_abstracts
abstract class AgronomicGuidelineRepository {
  Future<AgronomicGuideline?> getForCrop(int cropId);
}
