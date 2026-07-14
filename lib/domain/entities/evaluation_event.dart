/// Evaluation event row from `evaluation_events` (CLAUDE.md §7.2). Append-
/// only telemetry that stays on-device; exported as CSV from Settings for
/// the thesis evaluation chapter.
class EvaluationEvent {
  const EvaluationEvent({
    required this.id,
    required this.ts,
    required this.eventType,
    required this.payloadJson,
  });

  final int id;
  final DateTime ts;
  final String eventType;
  final String payloadJson;
}
