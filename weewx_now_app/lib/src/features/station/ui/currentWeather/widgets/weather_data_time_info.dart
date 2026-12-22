import 'package:shadcn_flutter/shadcn_flutter.dart';
import 'package:weewx_now_app/src/common/ui/themes/wn_colors.dart';
import 'package:weewx_now_app/src/common/ui/themes/wn_radii.dart';
import 'package:weewx_now_app/src/common/ui/themes/wn_spacings.dart';
import 'package:weewx_now_app/src/common/ui/themes/wn_themes.dart';

class WeatherDataTimeInfo extends StatelessWidget {
  const new({super.key, required this.outdated});

  final bool outdated;

  @override
  Widget build(BuildContext context) {
    return Card(
      theme: outdated
          ? WnTheme.of(context).cardTheme.copyWith(
              filled: () => true,
              fillColor: () => WnColors.of(context).cardWarningBackground,
              borderColor: () => WnColors.of(context).cardWarningBorder,
            )
          : null,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          if (outdated) ...[
            Padding(
              padding: const EdgeInsets.only(right: WnSpacings.l),
              child: Container(
                decoration: BoxDecoration(
                  color: WnColors.of(context).cardWarningIconBackground,
                  borderRadius: BorderRadius.circular(WnRadii.iconbox),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(WnSpacings.l),
                  child: Icon(
                    LucideIcons.triangleAlert,
                    color: WnColors.of(context).cardWarningIcon,
                  ),
                ),
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'DATA MAY BE OUTDATED',
                  style: Theme.of(context).typography.xSmall
                      .copyWith(color: WnColors.of(context).cardWarningStrong),
                ).xSmall,
                Gap(4),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text('Today, 14:42'),
                    Gap(8),
                    Text('•').small.muted,
                    Gap(8),
                    Text('2h 47m ago').small.muted,
                  ],
                ),
              ],
            ),
          ],
          if (!outdated) ...[
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('WEATHER DATA').xSmall.muted,
                Gap(4),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text('Today, 14:42'),
                    Gap(8),
                    Text('•').small.muted,
                    Gap(8),
                    Text('2 min ago').small.muted,
                  ],
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
