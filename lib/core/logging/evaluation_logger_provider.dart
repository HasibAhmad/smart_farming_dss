import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:smart_farming_dss/app/providers.dart';
import 'package:smart_farming_dss/core/logging/evaluation_logger.dart';

/// Shared singleton so any feature can `ref.read(evaluationLoggerProvider)`
/// and append to the local CLAUDE.md §7.2 event log.
final evaluationLoggerProvider = Provider<EvaluationLogger>(
  (ref) => EvaluationLogger(ref.watch(evaluationEventsRepositoryProvider)),
);
