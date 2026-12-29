import 'package:shadcn_flutter/shadcn_flutter.dart';
import 'package:weewx_now_app/src/common/ui/painters/oval_painter.dart';

class ConnectionStateIndicator extends StatelessWidget {
  const ConnectionStateIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(3.0),
      child: CustomPaint(
        size: Size(8, 8),
        painter: OvalPainter(color: Colors.green),
      ),
    );
  }
}
