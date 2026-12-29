import 'package:shadcn_flutter/shadcn_flutter.dart';
import 'package:weewx_now_app/src/features/station/ui/station_view_backing.dart';

class CurrentWeatherDashboardBacking {
  late final StationViewBacking stationViewBacking;
  ValueNotifier<int> indoorOutdoorTabIndex = ValueNotifier<int>(0);

  void init(StationViewBacking stationViewBacking) {
    this.stationViewBacking = stationViewBacking;
  }

  void dispose() {
    indoorOutdoorTabIndex.dispose();
  }
}
