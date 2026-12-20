import 'package:provider/provider.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';
import 'package:weewx_now_app/src/features/station/ui/station_view_backing.dart';

class StationLocation extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final currentStation = context.read<StationViewBacking>().currentStation.value;
    return Row(
      children: [
        if (currentStation != null) ...[
          Icon(LucideIcons.mapPin).iconXSmall.iconMutedForeground,
          Gap(4),
          Text(currentStation.location).xSmall.muted,
        ],
      ],
    );
  }
}
