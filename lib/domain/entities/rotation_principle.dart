/// One of the five canonical FAO crop-rotation principles seeded by
/// `data_pipeline/ingest/08_rotation_rules.py`. Surfaced by the
/// Knowledge → Rotation Principles screen and used as the tip pool
/// for the Today screen's "Tip of the day" block.
class RotationPrinciple {
  const RotationPrinciple({
    required this.id,
    required this.principleKey,
    required this.descriptionEn,
    required this.score,
    required this.citationKey,
  });

  final int id;
  final String principleKey;
  final String descriptionEn;
  final int score;
  final String citationKey;
}
