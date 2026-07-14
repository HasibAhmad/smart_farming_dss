import 'package:smart_farming_dss/domain/entities/diary_entry.dart';

abstract class DiaryRepository {
  Future<List<DiaryEntry>> forFarm(int farmId);
  Future<DiaryEntry?> getById(int id);

  Future<DiaryEntry> create(DiaryEntry entry);
  Future<void> update(DiaryEntry entry);
  Future<void> delete(int id);
}
