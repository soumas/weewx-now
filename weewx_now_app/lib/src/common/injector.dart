import 'package:get_it/get_it.dart';
import 'package:weewx_now_app/src/common/local_storage/hive_storage.dart';
import 'package:weewx_now_app/src/common/local_storage/local_storage.dart';
import 'package:weewx_now_app/src/common/utils/busy.dart';
import 'package:weewx_now_app/src/features/appsettings/data/repos/app_settings_repo_impl.dart';
import 'package:weewx_now_app/src/features/appsettings/domain/repos/app_settings_repo.dart';

void initInjector() {
  injector.registerSingleton<LocalStorage>(HiveStorage());

  injector.registerSingleton<AppSettingsRepo>(AppSettingsRepoImpl());

  injector.registerSingleton<BusyNotifier>(BusyNotifier());
}

final injector = GetIt.instance;
