import 'package:weewx_now_app/src/features/appsettings/domain/entities/app_settings.dart';

abstract class AppSettingsRepo {
  Future<AppSettings> get();
  Stream<AppSettings> watch();
  Future<void> save(AppSettings settings);
}
