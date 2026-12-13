import 'dart:async';

import 'package:shadcn_flutter/shadcn_flutter.dart';
import 'package:weewx_now_app/src/common/injector.dart';

class BusyNotifier extends ValueNotifier<BusyTaskState> {
  BusyNotifier() : super(BusyTaskState(runningTasks: []));

  Timer? _longRunningTaskTimer;

  Future<T> runTask<T>(Future<T> Function() task, {String? taskId, String? parentTaskId}) async {
    final taskInfo = BusyTaskInfo(startTime: DateTime.now(), taskId: taskId);
    value.runningTasks.add(taskInfo);
    _handleValueChange();
    try {
      return await task();
    } finally {
      value.runningTasks.remove(taskInfo);
      _handleValueChange();
    }
  }

  void _handleValueChange() {
    if (value.anyRunningTask &&
        !value.anyGlobalOrLongRunningTask &&
        _longRunningTaskTimer == null) {
      _longRunningTaskTimer = Timer.periodic(Duration(milliseconds: 100), (_) {
        if (value.anyRunningTask && value.anyGlobalOrLongRunningTask) {
          _handleValueChange();
        }
      });
    } else {
      _longRunningTaskTimer?.cancel();
      _longRunningTaskTimer = null;
    }
    notifyListeners();
  }
}

class BusyTaskState {
  BusyTaskState({required this.runningTasks});
  List<BusyTaskInfo> runningTasks;

  bool isRunning(String? taskId) => runningTasks.any((t) => t.taskId == taskId);

  bool get anyRunningTask => runningTasks.isNotEmpty;

  bool get anyGlobalOrLongRunningTask => runningTasks.any(
    (t) => t.taskId == null || DateTime.now().difference(t.startTime) > Duration(seconds: 5),
  );
}

class BusyTaskInfo {
  final DateTime startTime;
  final String? taskId;

  BusyTaskInfo({required this.startTime, this.taskId});
}

BusyNotifier get busy => injector<BusyNotifier>();
