/// Province-level suitability tier per CLAUDE.md §4.2.4.
///
/// `excellent`      — top-quartile producer AND yield ≥ national average.
/// `good`           — present at ≥1% of the province's total production.
/// `possible`       — present in the province but minor (<1%).
/// `notRecommended` — zero or negligible area in the province.
enum SuitabilityTier { excellent, good, possible, notRecommended }
