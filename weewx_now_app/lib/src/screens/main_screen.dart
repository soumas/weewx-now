import 'package:material_ui/material_ui.dart';
import 'package:weewx_now_app/src/common/injector.dart';
import 'package:weewx_now_app/src/common/l10n/generated/app_localizations.dart';
import 'package:weewx_now_app/src/common/local_storage/local_storage.dart';
import 'package:weewx_now_app/src/features/appsettings/domain/repos/app_settings_repo.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Main Screen')),
      body: Center(
        child: Column(
          children: [
            ElevatedButton(
              onPressed: () async {
                final settings = await injector<AppSettingsRepo>().get();
                await injector<AppSettingsRepo>().save(
                  settings.copyWith(darkMode: !(settings.darkMode ?? false)),
                );
              },
              child: const Text('change theme'),
            ),
            Text(AppLocalizations.of(context)!.appTitle),
            ElevatedButton(
              onPressed: () async {
                final settings = await injector<AppSettingsRepo>().get();
                await injector<AppSettingsRepo>().save(
                  settings.copyWith(language: settings.language == 'en' ? 'de' : 'en'),
                );
              },
              child: const Text('change language'),
            ),
            ElevatedButton(
              onPressed: () async {
                await localStorage.clear();
              },
              child: const Text('clear local settings'),
            ),
          ],
        ),
      ),
    );
  }
}
