import 'package:material_ui/material_ui.dart';

import 'src/features/app/ui/wn_app.dart';

import 'package:weewx_now_app/src/common/init.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await init();
  runApp(const WnApp());
}
