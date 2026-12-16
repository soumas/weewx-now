import 'package:shadcn_flutter/shadcn_flutter.dart' hide Expanded;
import 'package:weewx_now_app/src/common/injector.dart';
import 'package:weewx_now_app/src/common/l10n/generated/app_localizations.dart';
import 'package:weewx_now_app/src/common/local_storage/local_storage.dart';
import 'package:weewx_now_app/src/common/utils/busy.dart';
import 'package:weewx_now_app/src/common/widgets/wn_scaffold.dart';
import 'package:weewx_now_app/src/features/appsettings/domain/repos/app_settings_repo.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return WnScaffold(
      onRefresh: () async {
        return busy.runTask(() async {
          await Future.delayed(Duration(seconds: 6));
        });
      },
      appBar: AppBar(
        title: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [const Text('Garden Station'), ConnectionStateIndicator()],
        ),
        subtitle: Row(
          children: [
            Icon(LucideIcons.mapPin).iconXSmall.iconMutedForeground,
            Gap(4),
            Text('Freiburg, Germany').xSmall.muted,
          ],
        ),
        trailing: [IconButton.secondary(icon: Icon(LucideIcons.server), onPressed: () async {})],
      ),
      footers: [
        NavigationBar(
          backgroundColor: Colors.transparent,
          alignment: NavigationBarAlignment.spaceAround,
          selectedKey: ValueKey('home'),
          children: [
            NavigationItem(
              key: ValueKey('home'),
              label: Text('Aktuell'),
              child: Icon(LucideIcons.sunSnow),
            ),
            NavigationItem(
              key: ValueKey('settings'),
              label: Text('Verlauf'),
              child: Icon(LucideIcons.chartSpline),
            ),
            NavigationItem(child: SizedBox.shrink()),
            NavigationItem(
              key: ValueKey('settings2'),
              label: Text('Menü'),
              child: Icon(LucideIcons.menu),
            ),
          ],
        ),
      ],
      child: Column(
        children: [
          Card(
            theme: CardTheme(padding: EdgeInsets.all(16), borderColor: Colors.yellow, filled: true),
            child: Text('xxx'),
          ),
          PrimaryButton(
            onPressed: () async {
              final settings = await injector<AppSettingsRepo>().get();
              await injector<AppSettingsRepo>().save(
                settings.copyWith(darkMode: !(settings.darkMode ?? false)),
              );
            },
            child: const Text('change theme'),
          ),
          Text(AppLocalizations.of(context)!.appTitle),
          SecondaryButton(
            onPressed: () async {
              final settings = await injector<AppSettingsRepo>().get();
              await injector<AppSettingsRepo>().save(
                settings.copyWith(language: settings.language == 'en' ? 'de' : 'en'),
              );
            },
            child: const Text('change language'),
          ),
          LinkButton(
            onPressed: () async {
              await localStorage.clear();
            },
            child: const Text('clear local settings'),
          ),
          SizedBox(height: 30),
          Text('xxx'),
          SizedBox(height: 300),
          Text('yyy'),
        ],
      ),
    );
  }
}

class ConnectionStateIndicator extends StatelessWidget {
  const ConnectionStateIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(3.0),
      child: CustomPaint(
        size: Size(8, 8),
        painter: OvalPainter(color: Colors.red),
      ),
    );
  }
}

class OvalPainter extends CustomPainter {
  const OvalPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    canvas.drawOval(Rect.fromLTWH(0, 0, size.width, size.height), paint);
  }

  @override
  bool shouldRepaint(covariant OvalPainter oldDelegate) => false;
}
