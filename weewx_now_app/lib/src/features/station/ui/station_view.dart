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
    // Todo: index-handling schianr
    return IndexedStack(
      index: selectedStation == null
          ? 0
          : selectedMainMenuKey == MainMenu.currentWeather
          ? 1
          : selectedMainMenuKey == MainMenu.weatherHistory
          ? 2
          : selectedMainMenuKey == MainMenu.stationInfo
          ? 3
          : 0,
      children: [NoStationInfo(), CurrentWeatherDashboard(), WeatherHistoryDashboard(), StationInfoDashboard()],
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
