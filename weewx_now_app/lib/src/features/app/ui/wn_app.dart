import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:weewx_now_app/src/common/l10n/generated/app_localizations.dart';
import 'package:weewx_now_app/src/features/app/ui/wn_app_backing.dart';
import 'package:weewx_now_app/src/screens/main_screen.dart';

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
          listenable: Listenable.merge([backing.brightness, backing.locale]),
          builder: (context, child) {
            if (backing.brightness.value != null &&
                backing.locale.value != null) {
              return MaterialApp(
                title: 'Weewx Now',
                darkTheme: ThemeData.dark(),
                theme: ThemeData.light(),
                themeMode: backing.brightness.value! == Brightness.light
                    ? ThemeMode.light
                    : ThemeMode.dark,
                localizationsDelegates: AppLocalizations.localizationsDelegates,
                supportedLocales: AppLocalizations.supportedLocales,
                locale: backing.locale.value,
                home: MainScreen(),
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
