import 'package:provider/provider.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';
import 'package:weewx_now_app/src/features/app/ui/main_menu.dart';
import 'package:weewx_now_app/src/features/app/ui/main_menu_backing.dart';
import 'package:weewx_now_app/src/features/station/ui/currentWeather/current_weather_dashboard.dart';
import 'package:weewx_now_app/src/features/station/ui/stationInfo/station_info_dashboard.dart';
import 'package:weewx_now_app/src/features/station/ui/station_view_backing.dart';
import 'package:weewx_now_app/src/features/station/ui/weatherHistory/weather_history_dashboard.dart';

class StationView extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final selectedMainMenuKey = context.read<MainMenuBacking>().selectedKey.value;
    final selectedStation = context.read<StationViewBacking>().currentStation.value;
    return Stack(
      children: [
        Offstage(offstage: selectedStation != null, child: NoStationInfo()),
        Offstage(
          offstage: selectedStation == null || selectedMainMenuKey != MainMenu.currentWeather,
          child: CurrentWeatherDashboard(),
        ),
        Offstage(
          offstage: selectedStation == null || selectedMainMenuKey != MainMenu.weatherHistory,
          child: WeatherHistoryDashboard(),
        ),
        Offstage(
          offstage: selectedStation == null || selectedMainMenuKey != MainMenu.stationInfo,
          child: StationInfoDashboard(),
        ),
      ],
    );
  }
}

class NoStationInfo extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(children: [Text('NO STATION SELECTED')]);
  }
}
