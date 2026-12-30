import 'package:shadcn_flutter/shadcn_flutter.dart';
import 'package:weewx_now_app/src/common/ui/themes/wn_paddings.dart';

class MainScreenContentWrapper extends StatelessWidget {
  const new({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          physics: AlwaysScrollableScrollPhysics(),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight, minWidth: constraints.maxWidth),
            child: Padding(padding: WnPaddings.scaffoldContent.copyWith(bottom: 100), child: child),
          ),
        );
      },
    );
  }
}
