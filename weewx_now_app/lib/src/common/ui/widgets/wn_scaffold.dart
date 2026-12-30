import 'dart:ui' as ui;

import 'package:shadcn_flutter/shadcn_flutter.dart';
import 'package:weewx_now_app/src/common/ui/themes/wn_colors.dart';
import 'package:weewx_now_app/src/common/ui/themes/wn_paddings.dart';
import 'package:weewx_now_app/src/common/utils/busy.dart';

class WnScaffold extends StatelessWidget {
  const new({
    super.key,
    required this.child,
    required this.appBar,
    this.footers,
    this.onRefresh,
    this.onRefreshKey,
    this.contentPadding = WnPaddings.scaffoldContent,
    this.scrollable = true,
  });

  final Widget child;
  final AppBar appBar;
  final List<Widget>? footers;
  final Future<void> Function()? onRefresh;
  final GlobalKey<RefreshTriggerState>? onRefreshKey;
  final EdgeInsets contentPadding;
  final bool scrollable;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Scaffold(
        headers: [appBar],
        child: Stack(
          children: [
            onRefresh == null
                ? scrollable
                      ? SingleChildScrollView(
                          child: Padding(padding: contentPadding, child: child),
                        )
                      : child
                : RefreshTrigger(
                    key: onRefreshKey,
                    onRefresh: onRefresh,
                    indicatorBuilder: (context, stage) => stage.stage != TriggerStage.pulling ? SizedBox.shrink() : DefaultRefreshIndicator(stage: stage),
                    child: scrollable
                        ? LayoutBuilder(
                            builder: (context, constraints) {
                              return SingleChildScrollView(
                                physics: AlwaysScrollableScrollPhysics(),
                                child: ConstrainedBox(
                                  constraints: BoxConstraints(minHeight: constraints.maxHeight, minWidth: constraints.maxWidth),
                                  child: Padding(padding: contentPadding, child: child),
                                ),
                              );
                            },
                          )
                        : child,
                  ),
            if (footers != null)
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  color: WnColors.of(context).scaffoldBackground.withAlpha(196),
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      ...[
                        //Divider(),
                        ClipRect(
                          child: BackdropFilter.grouped(
                            filter: ui.ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                            child: Column(children: footers!),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ValueListenableBuilder(
              valueListenable: busy,
              builder: (context, busyState, child) {
                return Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: LinearProgressIndicator(
                    backgroundColor: Theme.of(context).colorScheme.border,
                    color: Theme.of(context).colorScheme.accent,
                    minHeight: busyState.anyGlobalOrLongRunningTask ? 2 : 1,
                    value: busyState.anyGlobalOrLongRunningTask ? null : 0,
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
