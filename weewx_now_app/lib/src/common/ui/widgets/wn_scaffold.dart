import 'package:shadcn_flutter/shadcn_flutter.dart';
import 'package:weewx_now_app/src/common/utils/busy.dart';

class WnScaffold extends StatelessWidget {
  const new({
    super.key,
    required this.child,
    required this.appBar,
    this.footers,
    this.onRefresh,
    this.onRefreshKey,
    this.contentPadding = const EdgeInsets.only(left: 24, right: 24, top: 16, bottom: 16),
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
      right: false,
      left: false,
      bottom: true,
      child: Scaffold(
        loadingProgressIndeterminate: busy.value.anyGlobalOrLongRunningTask,
        headers: [appBar, Divider()],
        footers: [
          if (footers != null) ...[
            Divider(),
            Container(
              color: ColorScheme.of(context).card,
              child: Column(children: footers!),
            ),
          ],
        ],
        child: onRefresh == null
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
      ),
    );
  }
}
