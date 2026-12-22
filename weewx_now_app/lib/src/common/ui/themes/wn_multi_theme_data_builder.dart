import 'package:shadcn_flutter/shadcn_flutter.dart';
import 'package:weewx_now_app/src/common/ui/themes/wn_themes.dart';

class WnMultiThemeDataBuilder extends StatelessWidget {
  final WnThemeData wnThemeData;
  final Widget child;

  const WnMultiThemeDataBuilder({super.key, required this.wnThemeData, required this.child});

  @override
  Widget build(BuildContext context) {
    return ComponentTheme(
      // cardTheme
      data: wnThemeData.cardTheme,
      child: ComponentTheme(data: wnThemeData.scaffoldTheme, child: child),
    );
  }
}
