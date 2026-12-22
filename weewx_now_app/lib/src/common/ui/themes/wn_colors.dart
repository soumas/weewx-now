import 'package:shadcn_flutter/shadcn_flutter.dart';
import 'package:shadcn_flutter/shadcn_flutter_extension.dart';

final colorsLight = WnColorData(
  baseScheme: ColorSchemes.lightSlate.copyWith(
    card: () => Colors.white,
    border: () => Colors.slate.shade200,
  ),
  scaffoldBackground: Colors.slate.shade50,
  cardWarningStrong: Colors.amber.shade600,
  cardWarningIcon: Colors.amber.shade600,
  cardWarningIconBackground: Colors.amber.shade100,
  cardWarningBackground: Colors.amber.shade50,
  cardWarningBorder: Colors.amber.shade200,
);
final colorsDark = WnColorData(
  baseScheme: ColorSchemes.darkSlate.copyWith(
    card: () => Colors.slate.shade800,
    border: () => Colors.slate.shade700,
  ),
  scaffoldBackground: Colors.gray.shade900,
  cardWarningStrong: Colors.orange.shade300,
  cardWarningIcon: Colors.orange.shade300,
  cardWarningIconBackground: Colors.yellow.shade900,
  cardWarningBackground: Colors.stone.shade800,
  cardWarningBorder: Colors.yellow.shade900,
);

class WnColors {
  static WnColorData of(BuildContext context) {
    return context.theme.brightness == Brightness.light ? colorsLight : colorsDark;
  }
}

class WnColorData {
  const WnColorData({
    required this.baseScheme,
    required this.scaffoldBackground,
    required this.cardWarningStrong,
    required this.cardWarningIcon,
    required this.cardWarningIconBackground,
    required this.cardWarningBackground,
    required this.cardWarningBorder,
  });
  final ColorScheme baseScheme;
  final Color scaffoldBackground;
  final Color cardWarningStrong;
  final Color cardWarningIcon;
  final Color cardWarningIconBackground;
  final Color cardWarningBackground;
  final Color cardWarningBorder;
}
