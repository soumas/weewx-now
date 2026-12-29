import 'package:shadcn_flutter/shadcn_flutter.dart';
import 'package:weewx_now_app/src/common/ui/themes/wn_colors.dart';
import 'package:weewx_now_app/src/common/ui/themes/wn_paddings.dart';
import 'package:weewx_now_app/src/common/ui/themes/wn_radii.dart';
import 'package:weewx_now_app/src/common/ui/themes/wn_spacings.dart';

class WebcamCard extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Select<String>(
                padding: EdgeInsets.all(WnSpacings.l),
                adaptiveOverlay: false,
                borderRadius: BorderRadius.only(topLeft: Radius.circular(WnRadii.card), topRight: Radius.circular(WnRadii.card)),
                filled: true,
                itemBuilder: (context, item) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [Text('Station Webcams').xSmall.muted, Gap(WnSpacings.s), Text('Webcam North')],
                  );
                },
                decoration: (_, _, _) => BoxDecoration(/* transparent background */),
                overlayConfiguration: PopoverConfiguration(alignment: AlignmentGeometry.topCenter),
                value: 'WebcamNorth',
                onChanged: (value) {},
                popup: SelectPopup(
                  items: const SelectItemList(
                    children: [
                      SelectItemButton(value: 'WebcamNorth', child: Text('Webcam North')),
                      SelectItemButton(value: 'WebcamSouth', child: Text('Webcam South')),
                    ],
                  ),
                ).call,
              ),
            ],
          ),
          Stack(
            fit: StackFit.loose,
            children: [
              Image.network('https://wetter.msgu.at/images/webcam/webcam_0_26122817021000.jpg', fit: BoxFit.cover),
              Positioned.fill(
                child: Container(
                  // decoration: BoxDecoration(
                  //   gradient: LinearGradient(
                  //     begin: Alignment.bottomCenter,
                  //     end: Alignment.topCenter,
                  //     stops: [0.0, 0.3, 1.0],
                  //     colors: [Colors.black.withAlpha(128), Colors.transparent, Colors.transparent],
                  //   ),
                  // ),
                  child: Padding(
                    padding: const EdgeInsets.all(WnSpacings.l),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        if (true) ...[
                          DestructiveBadge(
                            leading: Icon(LucideIcons.triangleAlert, color: WnColors.of(context).iconWarning),
                            trailing: Icon(LucideIcons.refreshCw),
                            onPressed: () {},
                            child: Text('Data may be outdated'),
                          ),
                        ],
                        if (true) ...[
                          OutlineBadge(
                            leading: Icon(LucideIcons.check, color: WnColors.of(context).iconInfo),
                            trailing: Icon(LucideIcons.refreshCw),
                            onPressed: () {},
                            child: Text('Latest image'),
                          ),
                        ],
                        PrimaryBadge(child: Text('Today, 13:32')),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: WnPaddings.card.copyWith(top: 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Gap(WnSpacings.l),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('10:42').xSmall, Text('Today, 14:42').xSmall]),
                    Gap(WnSpacings.s),
                    Slider(
                      min: 0,
                      max: 100,
                      value: SliderValue.single(80),
                      onChanged: (value) {},
                      valueIndicatorBuilder: (context, value) {
                        return TooltipContainer(child: Text('Today 13:32'));
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
