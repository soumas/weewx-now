import 'package:shadcn_flutter/shadcn_flutter.dart';
import 'package:weewx_now_app/src/common/ui/themes/wn_spacings.dart';

class CurrentWeatherDashboardTitle extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Current weather').xSmall.muted,
        Gap(WnSpacings.s),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [Text('Today, 14:42'), Gap(8), Text('•').small.muted, Gap(8), Text('2 min ago').small.muted],
        ),
        Gap(WnSpacings.m),
      ],
    );
  }
}
