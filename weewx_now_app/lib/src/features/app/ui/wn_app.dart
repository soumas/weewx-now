import 'package:provider/provider.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';
import 'package:weewx_now_app/src/common/utils/busy.dart';
import 'package:weewx_now_app/src/common/themes.dart';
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
                darkTheme: themeDark,
                theme: themeLight,
                themeMode: backing.brightness.value! == Brightness.light
                    ? ThemeMode.light
                    : ThemeMode.dark,
                background: backing.brightness.value! == Brightness.light
                    ? themeLight.colorScheme.card
                    : themeDark.colorScheme.card,
                localizationsDelegates: AppLocalizations.localizationsDelegates,
                supportedLocales: AppLocalizations.supportedLocales,
                locale: backing.locale.value,
                builder: (context, child) {
                  return MultiComponentTheme(
                    themes: backing.brightness.value! == Brightness.light
                        ? [CardTheme(borderColor: Colors.blue)]
                        : [CardTheme(borderColor: Colors.orange)],
                    child: child ?? SizedBox.shrink(),
                  );
                },
                initialRoute: '/',
                routes: {'/': (ctx) => MainScreen()},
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
