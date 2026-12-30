import 'package:shadcn_flutter/shadcn_flutter.dart';
import 'package:weewx_now_app/src/common/utils/busy.dart';
import 'package:weewx_now_app/src/features/station/domain/entities/station.dart';

class StationViewBacking {
  final String reloadTaskId = 'reloadStationView';
  final GlobalKey<RefreshTriggerState> onRefreshKey = GlobalKey<RefreshTriggerState>();

  final ValueNotifier<Station?> currentStation = ValueNotifier(null);
  final ValueNotifier<int> demoState2 = ValueNotifier(0);
  final ValueNotifier<int> demoState3 = ValueNotifier(0);

  void init() {
    currentStation.addListener(_currentStationChanged);
    reload();
  }

  Future<void> reload() {
    return busy.runTask(() async {
      await Future.delayed(Duration(seconds: 5));
      currentStation.value = Station(name: 'Garden Station', location: 'Freiburg, Germany ${DateTime.now().millisecondsSinceEpoch.toString().substring(10)}');
    }, taskId: reloadTaskId);
  }

  void _currentStationChanged() {
    demoState2.value = 0;
    demoState3.value = 0;
  }

  void dispose() {
    currentStation.removeListener(_currentStationChanged);
    currentStation.dispose();
    demoState2.dispose();
    demoState3.dispose();
  }
}
