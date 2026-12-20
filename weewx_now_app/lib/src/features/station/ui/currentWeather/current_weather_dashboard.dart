import 'package:provider/provider.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';
import 'package:weewx_now_app/src/features/station/ui/station_view_backing.dart';

class CurrentWeatherDashboard extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final backing = context.read<StationViewBacking>();
    return ValueListenableBuilder(
      valueListenable: backing.demoState1,
      builder: (context, value, child) {
        return Column(
          children: [
            Text('Current weather'),
            Text(backing.demoState1.value.toString()),
            PrimaryButton(
              onPressed: () {
                backing.demoState1.value = backing.demoState1.value + 1;
              },
              child: Text('xxxx'),
            ),
          ],
        );
      },
    );
  }
}
