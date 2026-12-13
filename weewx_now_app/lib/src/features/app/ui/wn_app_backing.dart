import 'dart:ui';

import 'package:shadcn_flutter/shadcn_flutter.dart';
import 'package:weewx_now_app/src/common/constants.dart';
import 'package:weewx_now_app/src/common/injector.dart';
import 'package:weewx_now_app/src/common/l10n/generated/app_localizations.dart';
import 'package:weewx_now_app/src/features/appsettings/domain/repos/app_settings_repo.dart';
import 'package:weewx_now_app/src/features/appsettings/domain/entities/app_settings.dart';

class WnAppBacking {
  ValueNotifier<Brightness?> brightness = ValueNotifier(null);
  ValueNotifier<Locale?> locale = ValueNotifier(null);
  ValueNotifier<bool> isBusy = ValueNotifier(false);

  Future<void> init() async {
    _apply(await injector.get<AppSettingsRepo>().get());
    injector.get<AppSettingsRepo>().watch().listen(_apply);
  }

  void _apply(AppSettings settings) {
    // apply brightness
    brightness.value = settings.darkMode == null
        ? PlatformDispatcher.instance.platformBrightness
        : (settings.darkMode! ? Brightness.dark : Brightness.light);

    // apply language
    final lc = settings.language ?? PlatformDispatcher.instance.locale.languageCode;
    locale.value = AppLocalizations.supportedLocales.firstWhere(
      (locale) => locale.languageCode == lc,
      orElse: () => Locale(kDefaultLanguageCode),
    );
  }

  void dispose() {
    brightness.dispose();
    locale.dispose();
    isBusy.dispose();
  }
}
