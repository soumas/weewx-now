import 'package:shadcn_flutter/shadcn_flutter.dart';
import 'package:weewx_now_app/src/common/ui/themes/wn_spacings.dart';

class ResponsiveColumnLayout extends StatelessWidget {
  const new({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final numColumns = constraints.maxWidth > 800 ? 2 : 1;
        final columnWidth = constraints.maxWidth / numColumns;
        final rowsPerColumn = (children.length / numColumns).ceil();
        return SizedBox(
          width: constraints.maxWidth,
          child: Row(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: List.generate(numColumns, (colIdx) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: List.generate(rowsPerColumn, (rowIdx) {
                  final idx = (rowIdx * numColumns) + colIdx;
                  return idx < children.length
                      ? Padding(
                          padding: const EdgeInsets.only(bottom: WnSpacings.l),
                          child: SizedBox(
                            width: columnWidth - (numColumns > 1 ? WnSpacings.m : 0),
                            child: children[idx],
                          ),
                        )
                      : SizedBox.shrink();
                }),
              );
            }),
          ),
        );
      },
    );
  }
}
