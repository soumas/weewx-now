import 'package:shadcn_flutter/shadcn_flutter.dart';
import 'package:weewx_now_app/src/common/ui/themes/wn_colors.dart';
import 'package:weewx_now_app/src/common/ui/themes/wn_radii.dart';
import 'package:weewx_now_app/src/common/ui/themes/wn_spacings.dart';

enum IconBoxSeverity { info, warning, error }

class IconBox extends StatelessWidget {
  const new({super.key, required this.icon, this.severity, this.backgroundColor, this.iconColor, this.size = 48});

  final Widget icon;
  final IconBoxSeverity? severity;
  final Color? backgroundColor;
  final Color? iconColor;
  final double size;

  @override
  Widget build(BuildContext context) {
    final fg = _evalFgColor(context);
    final bg = _evalBgColor(context);
    return SizedBox(
      width: size,
      child: Container(
        decoration: BoxDecoration(color: backgroundColor ?? bg, borderRadius: BorderRadius.circular(WnRadii.iconbox)),
        child: Padding(
          padding: const EdgeInsets.all(WnSpacings.m),
          child: LayoutBuilder(
            builder: (context, constraings) {
              return Center(
                child: IconTheme(
                  data: IconThemeData(color: fg, size: constraings.maxWidth),
                  child: icon,
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Color? _evalFgColor(BuildContext context) {
    if (iconColor != null) return iconColor!;
    switch (severity) {
      case IconBoxSeverity.warning:
        return WnColors.of(context).iconWarning;
      case IconBoxSeverity.error:
        return WnColors.of(context).iconError;
      case IconBoxSeverity.info:
        return WnColors.of(context).iconInfo;
      default:
        return Theme.of(context).colorScheme.primary;
    }
  }

  Color? _evalBgColor(BuildContext context) {
    if (backgroundColor != null) return backgroundColor!;
    switch (severity) {
      case IconBoxSeverity.warning:
        return WnColors.of(context).iconWarningBackground;
      case IconBoxSeverity.error:
        return WnColors.of(context).iconErrorBackground;
      case IconBoxSeverity.info:
        return WnColors.of(context).iconInfoBackground;
      default:
        return Colors.transparent;
    }
  }
}
