import 'package:flutter/widgets.dart';
import 'package:weewx_now_app/src/features/app/ui/main_menu.dart';

class MainMenuBacking {
  final ValueNotifier<Key> selectedKey = ValueNotifier(MainMenu.currentWeather);

  void onChange(Key newKey) {
    selectedKey.value = newKey;
  }

  void dispose() {
    selectedKey.dispose();
  }
}
