import 'package:shadcn_flutter/shadcn_flutter.dart';
import 'package:weewx_now_app/src/features/app/ui/wn_app.dart';

class GlobalErrorHandler {
  static void init() {
    // TODO: global error handling
    // // Catch UI errors (e.g., widget rendering issues)
    // FlutterError.onError = (FlutterErrorDetails details) {
    //   handle(details.exception, details.stack);
    // };

    // // Catch platform errors (e.g., issues on Android/iOS)
    // PlatformDispatcher.instance.onError = (error, stack) {
    //   handle(error, stack);
    //   return true; // Mark as handled to prevent default crash
    // };
  }

  static void handle(Object error, [StackTrace? stackTrace]) {
    if (rootKey.currentContext?.mounted ?? false) {
      // TODO: show error overlay to the user
      final context = rootKey.currentContext!;
      showOverlay(
        context,
        DialogConfiguration(),
        builder: (context) {
          return AlertDialog(
            title: Text('Error'),
            content: Text(error.toString()),
            actions: [TextButton(onPressed: () => Navigator.of(context).pop(), child: Text('OK'))],
          );
        },
      );
    } else {
      // TODO: Handle the case when the root context is not available.
    }
    // TODO: log error to a logging service or console
  }
}
