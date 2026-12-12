import 'package:weewx_now_app/src/common/injector.dart';
import 'package:weewx_now_app/src/common/local_storage/local_storage.dart';

Future<void> init() async {
  initInjector();
  await injector.get<LocalStorage>().init();
}
