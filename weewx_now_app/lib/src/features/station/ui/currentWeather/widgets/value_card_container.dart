import 'package:shadcn_flutter/shadcn_flutter.dart';
import 'package:weewx_now_app/src/common/ui/themes/wn_spacings.dart';
import 'package:weewx_now_app/src/features/station/ui/currentWeather/widgets/value_card.dart';

class ValueCardContainer extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final spacing = WnSpacings.xl;
        final width = constraints.maxWidth / 2 - spacing / 2;
        return Wrap(
          runSpacing: spacing,
          spacing: spacing,
          children: [
            SizedBox(
              width: width,
              child: ValueCard(icon: Icon(LucideIcons.droplets), title: 'Humidity', value: '64%', info: 'Dew point 11.7°'),
            ),
            SizedBox(
              width: width,
              child: ValueCard(icon: Icon(LucideIcons.wind), title: 'Wind', value: '8.4 km/h', info: 'From west • Guest 14.2'),
            ),
            SizedBox(
              width: width,
              child: ValueCard(icon: Icon(LucideIcons.gauge), title: 'Pressure', value: '1018 hPa', info: 'Steady over 3 hours'),
            ),
            SizedBox(
              width: width,
              child: ValueCard(icon: Icon(LucideIcons.cloudRain), title: 'Rain today', value: '0.4 mm', info: 'Rate 0.0 mm/h'),
            ),
          ],
        );
      },
    );
  }
}
