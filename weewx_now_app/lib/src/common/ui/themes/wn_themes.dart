import 'package:shadcn_flutter/shadcn_flutter.dart';
import 'package:shadcn_flutter/shadcn_flutter_extension.dart';
import 'package:weewx_now_app/src/common/ui/themes/wn_colors.dart';
import 'package:weewx_now_app/src/common/ui/themes/wn_paddings.dart';
import 'package:weewx_now_app/src/common/ui/themes/wn_radii.dart';

final themeDataLight = WnThemeData(
  mainTheme: ThemeData(colorScheme: colorsLight.baseScheme),
  cardTheme: CardTheme(borderColor: colorsLight.baseScheme.border, padding: WnPaddings.card, borderRadius: BorderRadius.circular(WnRadii.card)),
  scaffoldTheme: ScaffoldTheme(backgroundColor: colorsLight.scaffoldBackground, footerBackgroundColor: Colors.transparent),
);

final themeDataDark = WnThemeData(
  mainTheme: ThemeData(colorScheme: colorsDark.baseScheme),
  cardTheme: CardTheme(borderColor: colorsDark.baseScheme.border, padding: WnPaddings.card, borderRadius: BorderRadius.circular(WnRadii.card)),
  scaffoldTheme: ScaffoldTheme(backgroundColor: colorsDark.scaffoldBackground, footerBackgroundColor: Colors.transparent),
);

class WnTheme {
  static WnThemeData get light => themeDataLight;
  static WnThemeData get dark => themeDataDark;
  static WnThemeData of(BuildContext context) {
    return context.theme.brightness == Brightness.light ? themeDataLight : themeDataDark;
  }
}

class WnThemeData {
  const WnThemeData({required this.mainTheme, required this.cardTheme, required this.scaffoldTheme});
  final ThemeData mainTheme;
  final CardTheme cardTheme;
  final ScaffoldTheme scaffoldTheme;
}
