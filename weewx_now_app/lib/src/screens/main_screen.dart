import 'package:shadcn_flutter/shadcn_flutter.dart';
import 'package:weewx_now_app/src/common/injector.dart';
import 'package:weewx_now_app/src/common/l10n/generated/app_localizations.dart';
import 'package:weewx_now_app/src/common/local_storage/local_storage.dart';
import 'package:weewx_now_app/src/common/widgets/busy_builder.dart';
import 'package:weewx_now_app/src/common/widgets/spinner.dart';
import 'package:weewx_now_app/src/common/utils/busy.dart';
import 'package:weewx_now_app/src/features/appsettings/domain/repos/app_settings_repo.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: busy,
      builder: (context, busyState, child) {
        return Scaffold(
          loadingProgressIndeterminate: busyState.anyGlobalOrLongRunningTask,
          headers: [
            AppBar(
              title: Row(
                children: [
                  const Text('Garden Station'),
                  Gap(8),
                  IconButton.secondary(
                    icon: Icon(LucideIcons.info),
                    size: ButtonSize.small,
                    onPressed: () {
                      // Handle info button press
                    },
                  ),
                ],
              ),
              subtitle: Row(
                children: [
                  Icon(LucideIcons.mapPin).iconXSmall.iconMutedForeground,
                  Gap(4),
                  Text('Freiburg, Germany').xSmall.muted,
                ],
              ),
              trailing: [
                BusyBuilder(
                  taskId: 'refresh_main_screen',
                  builder: (context, isBusy) {
                    return IconButton.ghost(
                      icon: isBusy
                          ? Spinner(child: Icon(LucideIcons.refreshCw))
                          : Icon(LucideIcons.refreshCw).iconMutedForeground,
                      onPressed: isBusy
                          ? null
                          : () async {
                              final result = await busy.runTask<bool>(() async {
                                await Future.delayed(Duration(seconds: 3));
                                return true;
                              }, taskId: 'refresh_main_screen');
                              if (result) {
                                throw Exception('Refresh failed');
                              }
                              showToast(
                                context: context,
                                builder: (context, overlay) => Text(result.toString()),
                              );
                            },
                    );
                  },
                ),
              ],
            ),
            Divider(),
          ],
          footers: [
            Divider(),
            NavigationBar(
              alignment: NavigationBarAlignment.spaceAround,
              selectedKey: ValueKey('home'),
              children: [
                NavigationItem(
                  key: ValueKey('home'),
                  label: Text('Aktuell'),
                  child: Icon(LucideIcons.sunSnow),
                ),
                NavigationItem(
                  key: ValueKey('settings'),
                  label: Text('Verlauf'),
                  child: Icon(LucideIcons.chartSpline),
                ),
                NavigationItem(child: SizedBox.shrink()),
                NavigationItem(
                  key: ValueKey('settings2'),
                  label: Text('Menü'),
                  child: Icon(LucideIcons.menu),
                ),
              ],
            ),
          ],
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Card(
                theme: CardTheme(padding: const EdgeInsets.all(24)),
                child: Column(
                  children: [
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
                    PrimaryButton(
                      onPressed: () {
                        // Programmatically trigger the refresh without a pull gesture.
                      },
                      child: const Text('Refresh'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
