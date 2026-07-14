import 'package:freezed_annotation/freezed_annotation.dart';

part 'crop.freezed.dart';

/// A canonical crop entry from the master crop registry. Sourced from
/// `crops` (and joined to `crop_aliases` when resolving raw Dari names from
/// the original MAIL Excel files).
@freezed
abstract class Crop with _$Crop {
  const factory Crop({
    required int id,
    required String canonicalDari,
    required bool verifiedByExpert,
    String? canonicalPashto,
    String? canonicalEnglish,
    String? scientificName,
    String? cropFamily,
    String? cropCategory,
    String? iconAsset,
    String? notes,
  }) = _Crop;
}
