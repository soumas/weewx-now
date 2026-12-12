import 'package:weewx_now_app/src/common/local_storage/local_storage.dart';
import 'package:weewx_now_app/src/features/appsettings/domain/entities/app_settings.dart';
import 'package:weewx_now_app/src/features/appsettings/domain/repos/app_settings_repo.dart';

class AppSettingsRepoImpl implements AppSettingsRepo {
  static final String _localStorageKey = 'app_settings';

  @override
  Future<AppSettings> get() async {
    final result = await localStorage.get(_localStorageKey);
    return result != null ? result as AppSettings : AppSettings();
  }

  @override
  Stream<AppSettings> watch() {
    return localStorage.watch([_localStorageKey]).cast<AppSettings>();
  }

  @override
  Future<void> save(AppSettings settings) {
    return localStorage.put(_localStorageKey, settings);
  }
}
