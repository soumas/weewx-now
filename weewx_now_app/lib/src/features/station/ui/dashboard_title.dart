import 'package:shadcn_flutter/shadcn_flutter.dart';
import 'package:weewx_now_app/src/common/ui/themes/wn_spacings.dart';

class DashboardTitle extends StatelessWidget {
  const new({super.key, required this.title, required this.recordDate, required this.fetchDate});

  final String title;
  final DateTime recordDate;
  final DateTime fetchDate;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title).xSmall.muted,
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
