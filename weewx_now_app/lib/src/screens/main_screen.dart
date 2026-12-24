import 'package:provider/provider.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart' hide Expanded;
import 'package:weewx_now_app/src/common/ui/themes/wn_spacings.dart';
import 'package:weewx_now_app/src/common/ui/widgets/connection_state_indicator.dart';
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
                contentPadding: const EdgeInsets.only(top: WnSpacings.l, left: WnSpacings.l, right: WnSpacings.l, bottom: 100 /* bottom menu height */),
                onRefresh: () async {
                  return context.read<StationViewBacking>().reload();
                },
                appBar: AppBar(
                  title: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [StationName(), ConnectionStateIndicator()]),
                  subtitle: StationLocation(),
                  trailing: [WnDrawer()],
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
