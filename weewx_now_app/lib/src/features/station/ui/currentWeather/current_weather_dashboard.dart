import 'package:provider/provider.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';
import 'package:weewx_now_app/src/common/injector.dart';
import 'package:weewx_now_app/src/common/ui/widgets/responsive_column_layout.dart';
import 'package:weewx_now_app/src/features/appsettings/domain/repos/app_settings_repo.dart';
import 'package:weewx_now_app/src/features/station/ui/currentWeather/widgets/weather_data_time_info.dart';
import 'package:weewx_now_app/src/features/station/ui/station_view_backing.dart';

class CurrentWeatherDashboard extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final backing = context.read<StationViewBacking>();
    return ValueListenableBuilder(
      valueListenable: backing.demoState1,
      builder: (context, value, child) {
        return ResponsiveColumnLayout(
          children: [
            WeatherDataTimeInfo(outdated: false),
            WeatherDataTimeInfo(outdated: true),
            Card(
              fillColor: Colors.blue.shade600,
              borderColor: Colors.blue.shade600,
              filled: true,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Outdoor temperature').xSmall,
                          Gap(10),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('18.6', style: TextStyle(height: 1)).x5Large,
                              Gap(8),
                              Text('°C', style: TextStyle(height: 1)).x2Large,
                            ],
                          ),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.only(right: 32),
                        child: Icon(LucideIcons.cloudy, size: 56),
                      ),
                    ],
                  ),
                  Gap(50),
                  Text('Partly cloudy').small.bold,
                  Gap(4),
                  Text('Feels like 18° • High 21° / Low 11°').xSmall,
                ],
              ),
            ),
            PrimaryButton(
              onPressed: () async {
                final settings = await injector<AppSettingsRepo>().get();
                await injector<AppSettingsRepo>().save(
                  settings.copyWith(darkMode: !(settings.darkMode ?? false)),
                );
              },
              child: const Text('change theme'),
            ),
          ],
        );
      },
    );
  }
}
