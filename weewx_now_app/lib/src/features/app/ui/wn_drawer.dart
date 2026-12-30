import 'package:provider/provider.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';
import 'package:weewx_now_app/src/common/injector.dart';
import 'package:weewx_now_app/src/features/appsettings/domain/repos/app_settings_repo.dart';
import 'package:weewx_now_app/src/features/station/ui/station_view_backing.dart';
import 'package:weewx_now_app/src/screens/settings_screen.dart';

class WnDrawer extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return OverlayAnchor(
      anchor: #outerDrawerButton,
      child: IconButton.outline(
        icon: Icon(LucideIcons.menu),
        onPressed: () {
          open(context);
        },
      ),
    );
  }

  void open(BuildContext context) {
    showOverlay(
      context,
      DrawerConfiguration(anchor: LinkedAnchor(#outerDrawerButton), position: OverlayPosition.bottom),
      builder: (context) {
        return OverlayAnchor(
          anchor: #outerDrawerButton,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SecondaryButton(onPressed: () => Navigator.of(context).pushNamed(SettingsScreen.route), child: const Text('Settings')),
              Text(context.read<StationViewBacking>().currentStation.value?.name ?? 'not selected'),

              PrimaryButton(
                onPressed: () async {
                  final settings = await injector<AppSettingsRepo>().get();
                  await injector<AppSettingsRepo>().save(settings.copyWith(darkMode: !(settings.darkMode ?? false)));
                },
                child: const Text('change theme'),
              ),
            ],
          ),
        );
      },
    );
  }
}

/*
// Sequence of positions to cycle through as drawers are stacked.
List<OverlayPosition> positions = [
  OverlayPosition.end,
  OverlayPosition.end,
  OverlayPosition.bottom,
  OverlayPosition.bottom,
  OverlayPosition.top,
  OverlayPosition.top,
  OverlayPosition.start,
  OverlayPosition.start,
];

// Open a drawer and optionally open another from within it.
void open(int count) {
  final Symbol currentAnchor = Symbol('drawer_anchor_$count');
  showOverlay(
    context,
    DrawerConfiguration(
      anchor: LinkedAnchor(
        count == 0
            ? #outerDrawerButton
            : Symbol('drawer_anchor_${count - 1}'),
      ),
      expands: true,
      position: positions[count % positions.length],
    ),
    builder: (context) {
      return OverlayAnchor(
        anchor: currentAnchor,
        child: Container(
          padding: const EdgeInsets.all(48),
          child: IntrinsicWidth(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Drawer ${count + 1} at ${positions[count % positions.length].name}',
                ),
                const Gap(16),
                PrimaryButton(
                  onPressed: () {
                    // Open another drawer on top.
                    open(count + 1);
                  },
                  child: const Text('Open Another Drawer'),
                ),
                const Gap(8),
                SecondaryButton(
                  onPressed: () {
                    // Close the current top-most overlay.
                    closeOverlay(context);
                  },
                  child: const Text('Close Drawer'),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}

@override
Widget build(BuildContext context) {
  return OverlayAnchor(
    anchor: #outerDrawerButton,
    child: PrimaryButton(
      onPressed: () {
        open(0);
      },
      child: const Text('Open Drawer'),
    ),
  );
}


*/
