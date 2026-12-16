import 'package:shadcn_flutter/shadcn_flutter.dart';

final themeLight = ThemeData(
  colorScheme: ColorSchemes.lightSlate.copyWith(background: () => Color(0XFFf7f8fa)),
);
final themeDark = ThemeData(
  surfaceBlur: 10,
  colorScheme: ColorSchemes.darkSlate.copyWith(
    background: () => Color(0XFF0e1625),
    card: () => Color(0Xff182437),
  ),
);
