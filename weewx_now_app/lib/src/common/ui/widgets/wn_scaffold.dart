import 'dart:ui' as ui;

import 'package:shadcn_flutter/shadcn_flutter.dart';
import 'package:weewx_now_app/src/common/ui/themes/wn_colors.dart';
import 'package:weewx_now_app/src/common/ui/themes/wn_spacings.dart';
import 'package:weewx_now_app/src/common/utils/busy.dart';

class WnScaffold extends StatelessWidget {
  const new({
    super.key,
    required this.child,
    required this.appBar,
    this.footers,
    this.onRefresh,
    this.onRefreshKey,
    this.contentPadding = const EdgeInsets.symmetric(horizontal: WnSpacings.l, vertical: WnSpacings.xl),
  });

  final Widget child;
  final AppBar appBar;
  final List<Widget>? footers;
  final Future<void> Function()? onRefresh;
  final GlobalKey<RefreshTriggerState>? onRefreshKey;
  final EdgeInsets contentPadding;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Scaffold(
        loadingProgressIndeterminate: busy.value.anyGlobalOrLongRunningTask,
        headers: [appBar, Divider()],
        child: Stack(
          children: [
            onRefresh == null
                ? SingleChildScrollView(
                    child: Padding(padding: contentPadding, child: child),
                  )
                : RefreshTrigger(
                    key: onRefreshKey,
                    onRefresh: onRefresh,
                    child: SizedBox(
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          return SingleChildScrollView(
                            child: ConstrainedBox(
                              constraints: BoxConstraints(minHeight: constraints.maxHeight + 1),
                              child: Padding(padding: contentPadding, child: child),
                            ),
                          );
                        },
                      ),
                    ),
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
          ],
        ),
      ),
    );
  }
}
