import 'package:provider/provider.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';
import 'package:weewx_now_app/src/common/injector.dart';
import 'package:weewx_now_app/src/common/ui/widgets/responsive_column_layout.dart';
import 'package:weewx_now_app/src/features/appsettings/domain/repos/app_settings_repo.dart';
import 'package:weewx_now_app/src/features/station/ui/currentWeather/current_weather_dashboard_backing.dart';
import 'package:weewx_now_app/src/features/station/ui/currentWeather/widgets/current_weather_dashboard_title.dart';
import 'package:weewx_now_app/src/features/station/ui/currentWeather/widgets/current_conditions_card.dart';
import 'package:weewx_now_app/src/features/station/ui/currentWeather/widgets/outdoor_indoor_values_widget.dart';
import 'package:weewx_now_app/src/features/station/ui/currentWeather/widgets/weather_data_time_info.dart';
import 'package:weewx_now_app/src/features/station/ui/currentWeather/widgets/webcam_card.dart';
import 'package:weewx_now_app/src/features/station/ui/main_screen_content_wrapper.dart';
import 'package:weewx_now_app/src/features/station/ui/station_view_backing.dart';

class CurrentWeatherDashboard extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MainScreenContentWrapper(
      child: Provider<CurrentWeatherDashboardBacking>(
        create: (_) => CurrentWeatherDashboardBacking()..init(context.read<StationViewBacking>()),
        dispose: (context, value) => value.dispose(),
        builder: (context, child) {
          final backing = context.read<CurrentWeatherDashboardBacking>();
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CurrentWeatherDashboardTitle(),
              WeatherDataOutdatedInfoCard(),
              ResponsiveColumnLayout(
                children: [
                  CurrentConditionsCard(colorShades: Colors.blue),
                  OutdoorIndoorValuesWidget(backing: backing),
                  WebcamCard(),
                  PrimaryButton(
                    onPressed: () async {
                      final settings = await injector<AppSettingsRepo>().get();
                      await injector<AppSettingsRepo>().save(settings.copyWith(darkMode: !(settings.darkMode ?? false)));
                    },
                    child: const Text('change theme'),
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}
