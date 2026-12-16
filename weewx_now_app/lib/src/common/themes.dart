import 'package:shadcn_flutter/shadcn_flutter.dart';

final themeLight = ThemeData(
  colorScheme: ColorSchemes.lightSlate.copyWith(background: () => Color(0XFFf7f8fa)),
);
final themeDark = ThemeData(
  colorScheme: ColorSchemes.darkSlate.copyWith(
    background: () => Color(0XFF0e1625),
    card: () => Color(0Xff182437),
  ),
);

class MultiComponentTheme<T extends ComponentThemeData> extends StatelessWidget {
  final List<T> themes;
  final Widget child;

  const MultiComponentTheme({super.key, required this.themes, required this.child});

  @override
  Widget build(BuildContext context) {
    return themes.reversed.fold<Widget>(
      child,
      (currentChild, entry) => ComponentTheme(data: entry, child: currentChild),
    );
  }
}
