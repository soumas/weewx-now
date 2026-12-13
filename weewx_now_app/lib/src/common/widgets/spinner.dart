import 'package:flutter/widgets.dart';

class Spinner extends StatefulWidget {
  const Spinner({super.key, required this.child});

  final Widget child;

  @override
  State<Spinner> createState() => _SpinnerState();
}

class _SpinnerState extends State<Spinner> {
  double _turns = 0;
  final Duration _duration = Duration(seconds: 99999);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => setState(() {
        _turns = _duration.inSeconds.toDouble();
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedRotation(turns: _turns, duration: _duration, child: widget.child);
  }
}
