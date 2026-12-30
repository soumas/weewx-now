import 'package:shadcn_flutter/shadcn_flutter.dart';
import 'package:weewx_now_app/src/common/ui/themes/wn_colors.dart';
import 'package:weewx_now_app/src/common/ui/themes/wn_spacings.dart';
import 'package:weewx_now_app/src/common/ui/themes/wn_themes.dart';
import 'package:weewx_now_app/src/common/ui/widgets/icon_box.dart';

class WeatherDataOutdatedInfoCard extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: WnSpacings.xl),
      child: Card(
        theme: WnTheme.of(context).cardTheme
            .copyWith(filled: () => true, fillColor: () => WnColors.of(context).backgroundWarning, borderColor: () => WnColors.of(context).borderWarning),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Weather data may be outdated', style: Theme.of(context).typography.base.copyWith(color: WnColors.of(context).textWarning)),
                  Text('Record is 2h 47m old').xSmall.muted,
                ],
              ),
            ),
            Gap(WnSpacings.l),
            IconBox(icon: Icon(LucideIcons.triangleAlert), severity: IconBoxSeverity.warning),
          ],
        ),
      ),
    );
  }
}
