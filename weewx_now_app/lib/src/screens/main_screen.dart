import 'package:provider/provider.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart' hide Expanded;
import 'package:weewx_now_app/src/features/app/ui/main_menu_backing.dart';
import 'package:weewx_now_app/src/features/station/ui/main_screen_view.dart';
import 'package:weewx_now_app/src/features/station/ui/station_view_backing.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  static const route = '/';

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<MainMenuBacking>(create: (_) => MainMenuBacking(), dispose: (context, value) => value.dispose()),
        Provider<StationViewBacking>(create: (context) => StationViewBacking(), dispose: (context, value) => value.dispose()),
      ],
      builder: (_, _) => MainScreenView(),
    );
  }
}
