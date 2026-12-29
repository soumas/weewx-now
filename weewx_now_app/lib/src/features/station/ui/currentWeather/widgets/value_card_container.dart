import 'package:shadcn_flutter/shadcn_flutter.dart';
import 'package:weewx_now_app/src/common/ui/themes/wn_spacings.dart';
import 'package:weewx_now_app/src/features/station/ui/currentWeather/widgets/value_card.dart';

class ValueCardContainer extends StatelessWidget {
  const new({super.key, required this.cards});

  final List<ValueCard> cards;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final spacing = WnSpacings.xl;
        final width = constraints.maxWidth / 2 - spacing / 2;
        return Wrap(
          runSpacing: spacing,
          spacing: spacing,
          children: [for (var card in cards) SizedBox(width: width, child: card)],
        );
      },
    );
  }
}
