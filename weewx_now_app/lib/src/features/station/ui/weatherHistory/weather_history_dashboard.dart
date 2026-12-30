import 'package:shadcn_flutter/shadcn_flutter.dart';
import 'package:weewx_now_app/src/features/station/ui/dashboard_title.dart';
import 'package:weewx_now_app/src/features/station/ui/main_screen_content_wrapper.dart';
import 'package:weewx_now_app/src/features/station/ui/outdated_card.dart';

class WeatherHistoryDashboard extends StatelessWidget {
  const new({super.key});
  @override
  Widget build(BuildContext context) {
    return MainScreenContentWrapper(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          DashboardTitle(title: 'Weather history', recordDate: DateTime.now(), fetchDate: DateTime.now()),
          OutdatedCard(),
          Card(child: Text('b')),
        ],
      ),
    );
  }
}
