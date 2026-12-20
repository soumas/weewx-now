import 'package:shadcn_flutter/shadcn_flutter.dart';
import 'package:weewx_now_app/src/common/utils/busy.dart';

class BusyBuilder extends StatelessWidget {
  const BusyBuilder({super.key, required this.builder, this.taskId});

  final Function(BuildContext context, bool busy) builder;
  final String? taskId;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<BusyTaskState>(
      valueListenable: busy,
      builder: (context, value, child) {
        final isBusy = taskId != null ? value.isRunning(taskId) : value.anyRunningTask;
        return builder(context, isBusy);
      },
    );
  }
}
