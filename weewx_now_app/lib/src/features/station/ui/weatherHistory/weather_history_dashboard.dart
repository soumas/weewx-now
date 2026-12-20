import 'package:provider/provider.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';
import 'package:weewx_now_app/src/features/station/ui/station_view_backing.dart';

class WeatherHistoryDashboard extends StatelessWidget {
  const new({super.key});
  @override
  Widget build(BuildContext context) {
    final backing = context.read<StationViewBacking>();
    return ValueListenableBuilder(
      valueListenable: context.read<StationViewBacking>().demoState3,
      builder: (context, value, child) {
        return Column(
          children: [
            Text('Weather history'),
            Text(backing.demoState3.value.toString()),
            PrimaryButton(
              onPressed: () {
                backing.demoState3.value = backing.demoState3.value + 1;
              },
              child: Text('zzz'),
            ),
          ],
        );
      },
    );
  }
}
