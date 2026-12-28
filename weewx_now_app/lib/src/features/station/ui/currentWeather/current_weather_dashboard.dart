import 'package:provider/provider.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';
import 'package:weewx_now_app/src/common/injector.dart';
import 'package:weewx_now_app/src/common/ui/themes/wn_paddings.dart';
import 'package:weewx_now_app/src/common/ui/themes/wn_spacings.dart';
import 'package:weewx_now_app/src/common/ui/widgets/responsive_column_layout.dart';
import 'package:weewx_now_app/src/features/appsettings/domain/repos/app_settings_repo.dart';
import 'package:weewx_now_app/src/features/station/ui/currentWeather/widgets/current_conditions_card.dart';
import 'package:weewx_now_app/src/features/station/ui/currentWeather/widgets/value_card_container.dart';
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
            Text('Current Weather').semiBold,
            Card(
              padding: EdgeInsets.zero,
              child: Column(
                children: [
                  Padding(
                    padding: WnPaddings.card.copyWith(bottom: WnSpacings.m),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text('Station webcam'),
                        Gap(WnSpacings.m),
                        if (true /* >1 webcams*/ ) ...[
                          Select<String>(
                            padding: EdgeInsets.all(WnSpacings.m),
                            adaptiveOverlay: false,
                            itemBuilder: (context, item) {
                              return Text('Webcam North');
                            },
                            onChanged: (value) {},
                            value: 'WebcamNorth',
                            popup: SelectPopup(
                              items: const SelectItemList(
                                children: [
                                  SelectItemButton(value: 'WebcamNorth', child: Text('Webcam North')),
                                  SelectItemButton(value: 'WebcamSouth', child: Text('Webcam South')),
                                ],
                              ),
                            ).call,
                          ),
                          Gap(WnSpacings.m),
                        ],
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Stack(
                        fit: StackFit.loose,
                        children: [
                          Image.network('https://wetter.msgu.at/images/webcam/webcam_0_26122817021000.jpg', fit: BoxFit.cover),
                          Positioned.fill(child: Container(color: Colors.green.withAlpha(100))),
                        ],
                      ),
                    ],
                  ),
                  Padding(
                    padding: WnPaddings.card.copyWith(top: 0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Gap(WnSpacings.l),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('10:42').xSmall, Text('Today, 14:42').xSmall]),
                            Gap(WnSpacings.s),
                            Slider(
                              min: 0,
                              max: 100,
                              value: SliderValue.single(80),
                              onChanged: (value) {},
                              valueIndicatorBuilder: (context, value) {
                                return TooltipContainer(child: Text('Today 13:32'));
                              },
                              divisions: 10,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            WeatherDataTimeInfo(outdated: false),
            WeatherDataTimeInfo(outdated: true),
            CurrentConditionsCard(colorShades: Colors.blue),
            ValueCardContainer(),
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
    );
  }
}
