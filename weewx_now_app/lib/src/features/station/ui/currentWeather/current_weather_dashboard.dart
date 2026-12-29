import 'package:provider/provider.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';
import 'package:weewx_now_app/src/common/injector.dart';
import 'package:weewx_now_app/src/common/ui/widgets/responsive_column_layout.dart';
import 'package:weewx_now_app/src/features/appsettings/domain/repos/app_settings_repo.dart';
import 'package:weewx_now_app/src/features/station/ui/currentWeather/widgets/current_conditions_card.dart';
import 'package:weewx_now_app/src/features/station/ui/currentWeather/widgets/value_card_container.dart';
import 'package:weewx_now_app/src/features/station/ui/currentWeather/widgets/weather_data_time_info.dart';
import 'package:weewx_now_app/src/features/station/ui/currentWeather/widgets/webcam_card.dart';
import 'package:weewx_now_app/src/features/station/ui/station_view_backing.dart';

class CurrentWeatherDashboard extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final backing = context.read<StationViewBacking>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ValueListenableBuilder(
          valueListenable: backing.demoState1,
          builder: (context, value, child) {
            return ResponsiveColumnLayout(
              children: [
                WeatherDataTimeInfo(outdated: false),
                //WeatherDataTimeInfo(outdated: true),
                CurrentConditionsCard(colorShades: Colors.blue),
                ValueCardContainer(),
                WebcamCard(),
                PrimaryButton(
                  onPressed: () async {
                    final settings = await injector<AppSettingsRepo>().get();
                    await injector<AppSettingsRepo>().save(settings.copyWith(darkMode: !(settings.darkMode ?? false)));
                  },
                  child: const Text('change theme'),
                ),
              ],
            );
          },
        ),
      ],
    );
  }
}
