import 'package:provider/provider.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';
import 'package:weewx_now_app/src/features/station/ui/station_view_backing.dart';

class StationName extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final currentStation = context.read<StationViewBacking>().currentStation.value;
    return currentStation != null ? Text(currentStation.name) : SizedBox.shrink();
  }
}
