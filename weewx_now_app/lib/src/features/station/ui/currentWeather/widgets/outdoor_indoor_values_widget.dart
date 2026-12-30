import 'package:shadcn_flutter/shadcn_flutter.dart';
import 'package:weewx_now_app/src/common/ui/themes/wn_spacings.dart';
import 'package:weewx_now_app/src/features/station/ui/currentWeather/current_weather_dashboard_backing.dart';
import 'package:weewx_now_app/src/features/station/ui/currentWeather/widgets/value_card.dart';
import 'package:weewx_now_app/src/features/station/ui/currentWeather/widgets/value_card_container.dart';

class OutdoorIndoorValuesWidget extends StatefulWidget {
  const new({super.key, required this.backing});

  final CurrentWeatherDashboardBacking backing;

  @override
  State<OutdoorIndoorValuesWidget> createState() => _OutdoorIndoorValuesWidgetState();
}

class _OutdoorIndoorValuesWidgetState extends State<OutdoorIndoorValuesWidget> {
  var visibleTabIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TabList(
          index: visibleTabIndex,
          onChanged: (index) {
            setState(() {
              visibleTabIndex = index;
            });
          },
          children: const [
            TabItem(child: Row(children: [Icon(LucideIcons.trees), Gap(WnSpacings.m), Text('Outdoor')])),
            TabItem(child: Row(children: [Icon(LucideIcons.houseWifi), Gap(WnSpacings.m), Text('Indoor')])),
          ],
        ),
        Gap(WnSpacings.l),
        IndexedStack(
          index: visibleTabIndex,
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
    );
  }
}
