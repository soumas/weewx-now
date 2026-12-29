import 'package:shadcn_flutter/shadcn_flutter.dart';
import 'package:shadcn_flutter/shadcn_flutter_extension.dart';

final colorsLight = WnColorData(
  baseScheme: ColorSchemes.lightSlate.copyWith(card: () => Colors.white, border: () => Colors.slate.shade200),
  scaffoldBackground: Colors.slate.shade50,
  iconInfo: Colors.blue.shade500,
  iconInfoBackground: Colors.blue.shade50,
  iconWarning: Colors.amber.shade600,
  iconWarningBackground: Colors.amber.shade100,
  iconError: Colors.red.shade500,
  iconErrorBackground: Colors.red.shade100,
  textWarning: Colors.amber.shade600,
  backgroundWarning: Colors.amber.shade50,
  borderWarning: Colors.amber.shade200,
);
final colorsDark = WnColorData(
  baseScheme: ColorSchemes.darkSlate.copyWith(card: () => Colors.slate.shade800, border: () => Colors.slate.shade700),
  scaffoldBackground: Colors.gray.shade900,
  iconInfo: Colors.blue.shade300,
  iconInfoBackground: Colors.sky.shade950,
  iconWarning: Colors.orange.shade300,
  iconWarningBackground: Colors.yellow.shade900,
  iconError: Colors.red.shade100,
  iconErrorBackground: Colors.red.shade800,
  textWarning: Colors.orange.shade300,
  backgroundWarning: Colors.stone.shade800,
  borderWarning: Colors.yellow.shade900,
);

class WnColors {
  static WnColorData get light => colorsLight;
  static WnColorData get dark => colorsDark;
  static WnColorData of(BuildContext context) {
    return context.theme.brightness == Brightness.light ? colorsLight : colorsDark;
  }
}

class WnColorData {
  const WnColorData({
    required this.baseScheme,
    required this.scaffoldBackground,
    required this.iconInfo,
    required this.iconInfoBackground,
    required this.iconWarning,
    required this.iconWarningBackground,
    required this.iconError,
    required this.iconErrorBackground,
    required this.textWarning,
    required this.backgroundWarning,
    required this.borderWarning,
  });
  final ColorScheme baseScheme;
  final Color iconInfo;
  final Color iconInfoBackground;
  final Color iconWarning;
  final Color iconWarningBackground;
  final Color iconError;
  final Color iconErrorBackground;
  final Color scaffoldBackground;
  final Color textWarning;
  final Color backgroundWarning;
  final Color borderWarning;
}
