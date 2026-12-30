import 'package:weewx_now_app/src/features/station/ui/station_view_backing.dart';

class CurrentWeatherDashboardBacking {
  late final StationViewBacking stationViewBacking;

  void init(StationViewBacking stationViewBacking) {
    this.stationViewBacking = stationViewBacking;
  }

  void dispose() {}
}
