import 'package:shadcn_flutter/shadcn_flutter.dart';
import 'package:weewx_now_app/src/features/station/domain/entities/station.dart';

class StationViewBacking {
  final ValueNotifier<Station?> currentStation = ValueNotifier(null);
  final ValueNotifier<int> demoState1 = ValueNotifier(0);
  final ValueNotifier<int> demoState2 = ValueNotifier(0);
  final ValueNotifier<int> demoState3 = ValueNotifier(0);

  void init() {
    currentStation.addListener(_currentStationChanged);
    reload();
  }

  Future<void> reload() {
    currentStation.value = Station(name: 'Garden Station', location: 'Freiburg, Germany');
    return Future.delayed(Duration(seconds: 2));
  }

  void _currentStationChanged() {
    demoState1.value = 0;
    demoState2.value = 0;
    demoState3.value = 0;
  }

  void dispose() {
    currentStation.removeListener(_currentStationChanged);
    currentStation.dispose();
    demoState1.dispose();
    demoState2.dispose();
    demoState3.dispose();
  }
}
