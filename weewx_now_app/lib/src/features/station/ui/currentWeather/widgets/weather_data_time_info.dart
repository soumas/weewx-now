import 'package:shadcn_flutter/shadcn_flutter.dart';
import 'package:weewx_now_app/src/common/ui/themes/wn_colors.dart';
import 'package:weewx_now_app/src/common/ui/themes/wn_spacings.dart';
import 'package:weewx_now_app/src/common/ui/themes/wn_themes.dart';
import 'package:weewx_now_app/src/common/ui/widgets/icon_box.dart';

class WeatherDataTimeInfo extends StatelessWidget {
  const new({super.key, required this.outdated});

  final bool outdated;

  @override
  Widget build(BuildContext context) {
    return Card(
      theme: outdated
          ? WnTheme.of(context).cardTheme
                .copyWith(filled: () => true, fillColor: () => WnColors.of(context).backgroundWarning, borderColor: () => WnColors.of(context).borderWarning)
          : null,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          if (outdated) ...[
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Weather Data may be outdated', style: Theme.of(context).typography.xSmall.copyWith(color: WnColors.of(context).textWarning)).xSmall,
                Gap(4),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [Text('Today, 14:42'), Gap(8), Text('•').small.muted, Gap(8), Text('2h 47m ago').small.muted],
                ),
              ],
            ),
            Gap(WnSpacings.l),
            IconBox(icon: Icon(LucideIcons.triangleAlert), severity: IconBoxSeverity.warning),
          ],
          if (!outdated) ...[
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Weather Data').xSmall.muted,
                Gap(WnSpacings.s),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [Text('Today, 14:42'), Gap(8), Text('•').small.muted, Gap(8), Text('2 min ago').small.muted],
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
