import 'package:shadcn_flutter/shadcn_flutter.dart';
import 'package:weewx_now_app/src/common/ui/themes/wn_theme_data.dart';

final colorSchemeLight = ColorSchemes.lightSlate.copyWith(background: () => Color(0XFFf7f8fa));
final colorSchemeDark = ColorSchemes.darkSlate.copyWith(background: () => Color(0XFF0e1625));

final themeDataLight = WnThemeData(
  mainTheme: ThemeData(colorScheme: colorSchemeLight),
  cardTheme: CardTheme(borderColor: colorSchemeLight.border),
);

final themeDataDark = WnThemeData(
  mainTheme: ThemeData(colorScheme: colorSchemeDark),
  cardTheme: CardTheme(borderColor: colorSchemeDark.border),
);
