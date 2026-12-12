import 'package:weewx_now_app/src/common/injector.dart';

abstract class LocalStorage {
  Future<void> init();
  Future<void> put(String key, dynamic value);
  Future<dynamic> get(String key);
  Stream<dynamic> watch(List<String> keys);
  Future<dynamic> delete(String key);
  Future<dynamic> clear();
}

LocalStorage get localStorage => injector.get<LocalStorage>();
