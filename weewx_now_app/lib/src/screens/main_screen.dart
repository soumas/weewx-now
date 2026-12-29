import 'package:provider/provider.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart' hide Expanded;
import 'package:weewx_now_app/src/common/ui/themes/wn_paddings.dart';
import 'package:weewx_now_app/src/common/ui/widgets/busy_builder.dart';
import 'package:weewx_now_app/src/common/ui/widgets/connection_state_indicator.dart';
import 'package:weewx_now_app/src/common/ui/widgets/spinner.dart';
import 'package:weewx_now_app/src/common/ui/widgets/wn_scaffold.dart';
import 'package:weewx_now_app/src/features/app/ui/main_menu.dart';
import 'package:weewx_now_app/src/features/app/ui/main_menu_backing.dart';
import 'package:weewx_now_app/src/features/app/ui/wn_drawer.dart';
import 'package:weewx_now_app/src/features/station/ui/stationInfo/station_location.dart';
import 'package:weewx_now_app/src/features/station/ui/stationInfo/station_name.dart';
import 'package:weewx_now_app/src/features/station/ui/station_view.dart';
import 'package:weewx_now_app/src/features/station/ui/station_view_backing.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  static const route = '/';

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<MainMenuBacking>(create: (_) => MainMenuBacking(), dispose: (context, value) => value.dispose()),
        Provider<StationViewBacking>(create: (context) => StationViewBacking()..init(), dispose: (context, value) => value.dispose()),
      ],
      builder: (_, _) => Builder(
        builder: (context) {
          return ListenableBuilder(
            listenable: Listenable.merge([context.read<MainMenuBacking>().selectedKey, context.read<StationViewBacking>().currentStation]),
            builder: (context, child) {
              return WnScaffold(
                contentPadding: WnPaddings.scaffoldContent.copyWith(bottom: 100),
                onRefresh: () => context.read<StationViewBacking>().reload(),
                onRefreshKey: context.read<StationViewBacking>().onRefreshKey,
                appBar: AppBar(
                  title: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [StationName(), ConnectionStateIndicator()]),
                  subtitle: StationLocation(),
                  trailing: [
                    BusyBuilder(
                      builder: (context, busy) {
                        return IconButton(
                          variance: ButtonVariance.outline,
                          icon: busy ? Spinner(child: Icon(LucideIcons.refreshCw)) : Icon(LucideIcons.refreshCw),
                          onPressed: busy ? null : () => context.read<StationViewBacking>().onRefreshKey.currentState?.refresh(),
                        );
                      },
                      taskId: context.read<StationViewBacking>().reloadTaskId,
                    ),
                    WnDrawer(),
                  ],
                ),
                footers: [MainMenu()],
                child: StationView(),
              );
            },
          );
        },
      ),
    );
  }
}
