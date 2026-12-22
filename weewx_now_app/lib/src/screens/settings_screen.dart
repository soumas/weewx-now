import 'package:shadcn_flutter/shadcn_flutter.dart';
import 'package:weewx_now_app/src/common/injector.dart';
import 'package:weewx_now_app/src/common/l10n/generated/app_localizations.dart';
import 'package:weewx_now_app/src/common/local_storage/local_storage.dart';
import 'package:weewx_now_app/src/common/ui/widgets/wn_scaffold.dart';
import 'package:weewx_now_app/src/features/appsettings/domain/repos/app_settings_repo.dart';

class SettingsScreen extends StatelessWidget {
  const new({super.key});

  static const route = '/settings';

  @override
  Widget build(BuildContext context) {
    return WnScaffold(
      appBar: AppBar(
        leading: [
          IconButton.ghost(
            icon: Icon(LucideIcons.chevronLeft),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
        title: Text('xxx einstellungen'),
        backgroundColor: Colors.transparent,
      ),
      child: Column(
        children: [
          Card(child: Text('xxx')),
          Divider(),
          PrimaryButton(
            onPressed: () async {
              final settings = await injector<AppSettingsRepo>().get();
              await injector<AppSettingsRepo>().save(
                settings.copyWith(darkMode: !(settings.darkMode ?? false)),
              );
            },
            child: const Text('change theme'),
          ),
          Text(AppLocalizations.of(context)!.appTitle),
          SecondaryButton(
            onPressed: () async {
              final settings = await injector<AppSettingsRepo>().get();
              await injector<AppSettingsRepo>().save(
                settings.copyWith(language: settings.language == 'en' ? 'de' : 'en'),
              );
            },
            child: const Text('change language'),
          ),
          LinkButton(
            onPressed: () async {
              await localStorage.clear();
            },
            child: const Text('clear local settings'),
          ),
          SizedBox(height: 30),
          Text('xxx'),
          SizedBox(height: 300),
          Text('yyy'),
        ],
      ),
    );
  }
}
