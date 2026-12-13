import 'package:weewx_now_app/src/common/injector.dart';
import 'package:weewx_now_app/src/common/local_storage/local_storage.dart';
import 'package:weewx_now_app/src/common/utils/global_error_handler.dart';

Future<void> init() async {
  GlobalErrorHandler.init();
  initInjector();
  await injector.get<LocalStorage>().init();
}
