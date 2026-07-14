/// Discrete yield-goal levels offered by the planner UI.
///
/// The fertilizer-engine modifier curve is intentionally narrower than the
/// yield-goal label suggests (a "+40% yield" goal applies a +20% fertilizer
/// nudge, not +40%). The curve is documented in
/// `docs/thesis-appendix/validation-checklist.md` as one of the items
/// requiring agronomist sign-off.
enum YieldGoal {
  low(fertilizerModifier: -0.10, targetYieldRatio: 0.70),
  provincialAverage(fertilizerModifier: 0, targetYieldRatio: 1),
  plus20(fertilizerModifier: 0.10, targetYieldRatio: 1.20),
  plus40(fertilizerModifier: 0.20, targetYieldRatio: 1.40);

  const YieldGoal({
    required this.fertilizerModifier,
    required this.targetYieldRatio,
  });

  /// Multiplier applied to the base fertilizer dosage (e.g. -0.10 → ×0.9).
  final double fertilizerModifier;

  /// Multiplier applied to the provincial-average yield to get the target
  /// yield used for the "exceeds provincial p90" warning.
  final double targetYieldRatio;
}
