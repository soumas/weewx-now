import 'package:provider/provider.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';
import 'package:weewx_now_app/src/features/station/ui/main_screen_content_wrapper.dart';
import 'package:weewx_now_app/src/features/station/ui/station_view_backing.dart';

class WeatherHistoryDashboard extends StatelessWidget {
  const new({super.key});
  @override
  Widget build(BuildContext context) {
    final backing = context.read<StationViewBacking>();
    return MainScreenContentWrapper(
      child: ValueListenableBuilder(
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
              Text('Weather history'),
              Text('Weather history'),
              Text('Weather history'),
              Text('Weather history'),
              Text('Weather history'),
              Text('Weather history'),
              Text('Weather history'),
              Text('Weather history'),
              Text('Weather history'),
              Text('Weather history'),
              Text('Weather history'),
              Text('Weather history'),
              Text('Weather history'),
              Text('Weather history'),
              Text('Weather history'),
              Text('Weather history'),
              Text('Weather history'),
              Text('Weather history'),
              Text('Weather history'),
              Text('Weather history'),
              Text('Weather history'),
              Text('Weather history'),
              Text('Weather history'),
              Text('Weather history'),
              Text('Weather historyg'),
              Text('Weather history'),
              Text('Weather history'),
              Text('Weather history'),
              Text('Weather history'),
              Text('Weather history'),
              Text('Weather history'),
              Text('Weather history'),
              Text('Weather history'),
              Text('Weather history'),
              Text('Weather history'),
              Text('Weather history'),
              Text('Weather history'),
              Text('Weather history'),
              Text('Weather historyx'),
              Text('Weather history'),
              Text('Weather history'),
            ],
          );
        },
      ),
    );
  }
}
