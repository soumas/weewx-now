import 'package:provider/provider.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';
import 'package:weewx_now_app/src/common/routes.dart';
import 'package:weewx_now_app/src/common/ui/themes/wn_multi_theme_data_builder.dart';
import 'package:weewx_now_app/src/common/utils/busy.dart';
import 'package:weewx_now_app/src/common/ui/themes/wn_themes.dart';
import 'package:weewx_now_app/src/common/l10n/generated/app_localizations.dart';
import 'package:weewx_now_app/src/features/app/ui/wn_app_backing.dart';
import 'package:weewx_now_app/src/screens/main_screen.dart';

final GlobalKey<NavigatorState> rootKey = GlobalKey<NavigatorState>();

class WnApp extends StatelessWidget {
  const WnApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Provider(
      create: (context) => WnAppBacking()..init(),
      dispose: (context, backing) => backing.dispose(),
      builder: (context, child) {
        final backing = Provider.of<WnAppBacking>(context);
        return ListenableBuilder(
          listenable: Listenable.merge([backing.brightness, backing.locale, busy]),
          builder: (context, child) {
            if (backing.brightness.value != null && backing.locale.value != null) {
              return ShadcnApp(
                navigatorKey: rootKey,
                title: 'Weewx Now',
                theme: themeDataLight.mainTheme,
                darkTheme: themeDataDark.mainTheme,
                themeMode: backing.brightness.value! == Brightness.light
                    ? ThemeMode.light
                    : ThemeMode.dark,
                background: backing.brightness.value! == Brightness.light
                    ? themeDataLight.cardTheme.fillColor
                    : themeDataDark.cardTheme.fillColor,
                localizationsDelegates: AppLocalizations.localizationsDelegates,
                supportedLocales: AppLocalizations.supportedLocales,
                locale: backing.locale.value,
                routes: routes,
                initialRoute: MainScreen.route,
                builder: (context, child) {
                  return WnMultiThemeDataBuilder(
                    wnThemeData: backing.brightness.value! == Brightness.light
                        ? themeDataLight
                        : themeDataDark,
                    child: child ?? SizedBox.shrink(),
                  );
                },
              );
            } else {
              return SizedBox.shrink();
            }
          },
        );
      },
    );
  }
}
