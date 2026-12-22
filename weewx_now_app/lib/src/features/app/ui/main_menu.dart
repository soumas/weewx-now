import 'package:provider/provider.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';
import 'package:weewx_now_app/src/common/l10n/msg.dart';
import 'package:weewx_now_app/src/features/app/ui/main_menu_backing.dart';

class MainMenu extends StatelessWidget {
  const new({super.key});

  static const currentWeather = Key('currentWeather');
  static const weatherHistory = Key('weatherHistory');
  static const stationInfo = Key('stationInfo');

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      backgroundColor: Theme.of(context).colorScheme.card,
      alignment: NavigationBarAlignment.spaceAround,
      onSelected: (key) {
        context.read<MainMenuBacking>().onChange(key!);
      },
      selectedKey: context.read<MainMenuBacking>().selectedKey.value,
      children: [
        NavigationItem(
          key: currentWeather,
          label: Text(msg.mainmenuCurrent),
          style: ButtonStyle.text(density: ButtonDensity.icon),
          child: Icon(LucideIcons.sunSnow),
        ),
        NavigationItem(
          key: weatherHistory,
          label: Text(msg.mainmenuHistory),
          style: ButtonStyle.text(density: ButtonDensity.icon),
          child: Icon(LucideIcons.chartSpline),
        ),
        NavigationItem(
          key: stationInfo,
          label: Text(msg.mainmenuConnections),
          style: ButtonStyle.text(density: ButtonDensity.icon),
          child: Icon(LucideIcons.server),
        ),
      ],
    );
  }
}
