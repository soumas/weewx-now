import 'package:hive_ce_flutter/adapters.dart';
import 'package:material_ui/material_ui.dart';
import 'package:weewx_now_app/hive/hive_registrar.g.dart';
import 'package:weewx_now_app/src/common/local_storage/local_storage.dart';

class HiveStorage implements LocalStorage {
  static const String _hiveBoxName = 'local_storage';
  static late final AppLifecycleListener _listener;
  static late final Box _box;

  @override
  Future<void> init() async {
    await Hive.initFlutter();
    Hive.registerAdapters();
    _box = await Hive.openBox(_hiveBoxName);
    _listener = AppLifecycleListener(
      onDetach: () async {
        await Hive.close();
        _listener.dispose();
      },
    );
  }

  @override
  Future<void> put(String key, dynamic value) async {
    await _box.put(key, value);
  }

  @override
  Future<dynamic> get(String key) async {
    return _box.get(key);
  }

  @override
  Stream<dynamic> watch(List<String> keys) {
    return _box
        .watch()
        .where((event) => keys.contains(event.key))
        .map((event) => event.value);
  }

  @override
  Future<dynamic> delete(String key) async {
    return _box.delete(key);
  }

  @override
  Future<dynamic> clear() async {
    return _box.clear();
  }
}
