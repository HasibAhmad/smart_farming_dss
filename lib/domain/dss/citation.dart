import 'package:freezed_annotation/freezed_annotation.dart';

part 'citation.freezed.dart';

/// A pointer to a row in `docs/thesis-appendix/citations.bib`.
///
/// Engines emit citations alongside every block they produce so the UI and
/// the exported PDF can show "based on FAO 2020, p. 23" next to each value.
@freezed
abstract class Citation with _$Citation {
  const factory Citation({required String key, String? label, String? url}) =
      _Citation;
}
