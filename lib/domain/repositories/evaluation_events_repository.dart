import 'package:smart_farming_dss/domain/entities/evaluation_event.dart';

abstract class EvaluationEventsRepository {
  Future<int> log({required String eventType, required String payloadJson});
  Future<List<EvaluationEvent>> getAll();
  Future<void> deleteAll();
}
