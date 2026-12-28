import 'package:shadcn_flutter/shadcn_flutter.dart';
import 'package:weewx_now_app/src/common/ui/themes/wn_spacings.dart';
import 'package:weewx_now_app/src/common/ui/widgets/icon_box.dart';

class ValueCard extends StatelessWidget {
  const new({super.key, required this.icon, required this.title, this.value, this.info});

  final Icon icon;
  final String title;
  final String? value;
  final String? info;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: AspectRatio(
        aspectRatio: 1,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            IconBox(icon: icon, severity: IconBoxSeverity.info),
            Gap(WnSpacings.s),
            Text(title).small.muted,
            Expanded(child: SizedBox.shrink()),
            Text(value ?? '-').x2Large,
            Gap(WnSpacings.s),
            Text(info ?? '').xSmall.muted,
          ],
        ),
      ),
    );
  }
}
