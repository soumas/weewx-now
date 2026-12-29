import 'package:provider/provider.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';
import 'package:weewx_now_app/src/common/ui/themes/wn_spacings.dart';
import 'package:weewx_now_app/src/common/ui/widgets/responsive_column_layout.dart';
import 'package:weewx_now_app/src/features/station/ui/currentWeather/current_weather_dashboard_backing.dart';
import 'package:weewx_now_app/src/features/station/ui/currentWeather/widgets/current_conditions_card.dart';
import 'package:weewx_now_app/src/features/station/ui/currentWeather/widgets/value_card.dart';
import 'package:weewx_now_app/src/features/station/ui/currentWeather/widgets/value_card_container.dart';
import 'package:weewx_now_app/src/features/station/ui/currentWeather/widgets/weather_data_time_info.dart';
import 'package:weewx_now_app/src/features/station/ui/currentWeather/widgets/webcam_card.dart';
import 'package:weewx_now_app/src/features/station/ui/station_view_backing.dart';

class CurrentWeatherDashboard extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Provider<CurrentWeatherDashboardBacking>(
      create: (_) => CurrentWeatherDashboardBacking()..init(context.read<StationViewBacking>()),
      dispose: (context, value) => value.dispose(),
      builder: (context, child) {
        final backing = context.read<CurrentWeatherDashboardBacking>();
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListenableBuilder(
              listenable: Listenable.merge([backing.indoorOutdoorTabIndex]),
              builder: (context, child) {
                return ResponsiveColumnLayout(
                  children: [
                    WeatherDataTimeInfo(outdated: false),
                    //WeatherDataTimeInfo(outdated: true),
                    CurrentConditionsCard(colorShades: Colors.blue),
                    Column(
                      children: [
                        TabList(
                          index: backing.indoorOutdoorTabIndex.value,
                          onChanged: (index) {
                            backing.indoorOutdoorTabIndex.value = index;
                          },
                          children: const [
                            TabItem(child: Text('Outdoor')),
                            TabItem(child: Text('Indoor')),
                          ],
                        ),
                        Gap(WnSpacings.l),
                        IndexedStack(
                          index: backing.indoorOutdoorTabIndex.value,
                          children: const [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ValueCardContainer(
                                  cards: [
                                    ValueCard(icon: Icon(LucideIcons.droplets), title: 'Humidity', value: '64%', info: 'Dew point 11.7°'),
                                    ValueCard(icon: Icon(LucideIcons.wind), title: 'Wind', value: '8.4 km/h', info: 'From west • Gust 14.2'),
                                    ValueCard(icon: Icon(LucideIcons.gauge), title: 'Pressure', value: '1018 hPa', info: 'Steady over 3 hours'),
                                    ValueCard(icon: Icon(LucideIcons.cloudRain), title: 'Rain today', value: '0.4 mm', info: 'Rate 0.0 mm/h'),
                                  ],
                                ),
                              ],
                            ),
                            ValueCardContainer(
                              cards: [
                                ValueCard(icon: Icon(LucideIcons.thermometer), title: 'Temperature', value: '21.3°C'),
                                ValueCard(icon: Icon(LucideIcons.droplets), title: 'Humidity', value: '53%'),
                                ValueCard(icon: Icon(LucideIcons.gauge), title: 'Pressure', value: '918 hPa'),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                    WebcamCard(),
                    // PrimaryButton(
                    //   onPressed: () async {
                    //     final settings = await injector<AppSettingsRepo>().get();
                    //     await injector<AppSettingsRepo>().save(settings.copyWith(darkMode: !(settings.darkMode ?? false)));
                    //   },
                    //   child: const Text('change theme'),
                    // ),
                  ],
                );
              },
            ),
          ],
        );
      },
    );
  }
}
