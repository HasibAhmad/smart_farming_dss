import 'package:smart_farming_dss/domain/entities/province.dart';

abstract class ProvinceRepository {
  Future<List<Province>> getAll();
  Future<Province?> getById(int provinceId);
}
