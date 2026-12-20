import 'package:shadcn_flutter/shadcn_flutter.dart';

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
