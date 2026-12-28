import 'package:shadcn_flutter/shadcn_flutter.dart';
import 'package:weewx_now_app/src/common/ui/themes/wn_colors.dart';
import 'package:weewx_now_app/src/common/ui/themes/wn_paddings.dart';
import 'package:weewx_now_app/src/common/ui/themes/wn_themes.dart';

class CurrentConditionsCard extends StatelessWidget {
  const new({super.key, required this.colorShades});

  final ColorShades colorShades;

  @override
  Widget build(BuildContext context) {
    final color1 = colorShades.shade500.withAlpha(180);
    final color2 = colorShades.shade600.withAlpha(180);
    return AspectRatio(
      aspectRatio: 16 / 9,
      child: Container(
        clipBehavior: Clip.hardEdge,
        decoration: BoxDecoration(
          borderRadius: WnTheme.of(context).cardTheme.borderRadius,
          gradient: LinearGradient(
            colors: [color1, color2, color2],
            begin: const FractionalOffset(0.0, 1.0),
            end: const FractionalOffset(1.0, 0.0),
            stops: [0.0, 0.6, 1.0],
          ),
        ),
        child: Padding(
          padding: WnPaddings.card,
          child: Stack(
            children: [
              SizedBox.expand(child: CustomPaint(painter: _DecoPainter())),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Outdoor temperature', style: TextStyle(color: colorsDark.baseScheme.foreground)).xSmall,
                          Gap(10),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('18.6', style: TextStyle(height: 1, color: colorsDark.baseScheme.foreground)).x5Large,
                              Gap(8),
                              Text('°C', style: TextStyle(height: 1, color: colorsDark.baseScheme.foreground)).x2Large,
                            ],
                          ),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.only(right: 32),
                        child: Icon(LucideIcons.cloudy, size: 56, color: colorsDark.baseScheme.foreground),
                      ),
                    ],
                  ),
                  Expanded(child: SizedBox.shrink()),
                  Text('Partly cloudy', style: TextStyle(color: colorsDark.baseScheme.foreground)).small.bold,
                  Gap(4),
                  Text('Feels like 18° • High 21° / Low 11°', style: TextStyle(color: colorsDark.baseScheme.foreground)).xSmall,
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DecoPainter extends CustomPainter {
  const _DecoPainter();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawCircle(
      Offset(size.width - 30, -10),
      150,
      Paint()
        ..color = Colors.white.withAlpha(10)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 40,
    );
    canvas.drawCircle(
      Offset(size.width - 59, 47),
      50,
      Paint()
        ..color = Colors.white.withAlpha(30)
        ..style = PaintingStyle.fill,
    );
  }

  @override
  bool shouldRepaint(covariant _DecoPainter oldDelegate) => false;
}
