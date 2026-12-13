import 'dart:async';

import 'package:shadcn_flutter/shadcn_flutter.dart';
import 'package:weewx_now_app/src/common/utils/global_error_handler.dart';

import 'src/features/app/ui/wn_app.dart';

import 'package:weewx_now_app/src/common/init.dart';

void main() async {
  runZonedGuarded(
    () async {
      WidgetsFlutterBinding.ensureInitialized();
      await init();
      runApp(const WnApp());
    },
    (error, stack) {
      GlobalErrorHandler.handle(error, stack);
    },
  );
}
