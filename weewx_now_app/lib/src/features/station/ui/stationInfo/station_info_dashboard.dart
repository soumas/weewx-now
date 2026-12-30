import 'package:provider/provider.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';
import 'package:weewx_now_app/src/features/station/ui/main_screen_content_wrapper.dart';
import 'package:weewx_now_app/src/features/station/ui/station_view_backing.dart';

class StationInfoDashboard extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final backing = context.read<StationViewBacking>();
    return MainScreenContentWrapper(
      child: ValueListenableBuilder(
        valueListenable: backing.demoState2,
        builder: (context, value, child) {
          return Column(
            children: [
              Text('Station Info'),
              Text(backing.demoState2.value.toString()),
              PrimaryButton(
                onPressed: () {
                  backing.demoState2.value = backing.demoState2.value + 1;
                },
                child: Text('xxxx'),
              ),
            ],
          );
        },
      ),
    );
  }
}
