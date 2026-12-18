import 'package:material_ui/material_ui.dart';

abstract final class AppTheme {
  static ThemeData build(bool dark) {
    final ink = dark ? const Color(0xfff4f4f5) : const Color(0xff18181b);
    final bg = dark ? const Color(0xff121214) : const Color(0xfff8f7f4);
    final scheme =
        ColorScheme.fromSeed(
          seedColor: const Color(0xff26466d),
          brightness: dark ? Brightness.dark : Brightness.light,
        ).copyWith(
          primary: ink,
          onPrimary: bg,
          onSurface: ink,
          surface: dark ? const Color(0xff1a1a1e) : Colors.white,
          outlineVariant: dark
              ? const Color(0xff39393d)
              : const Color(0xffe4e1db),
        );
    return ThemeData(
      colorScheme: scheme,
      scaffoldBackgroundColor: bg,
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(minimumSize: const Size(48, 52)),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(48, 52),
          backgroundColor: scheme.surface,
          side: BorderSide(color: scheme.outlineVariant),
        ),
      ),
      inputDecorationTheme: const InputDecorationTheme(
        border: OutlineInputBorder(),
      ),
    );
  }
}

abstract final class AppSpacing {
  static const maxWidth = 1160.0;
  static double gutter(double width) => width < 600
      ? 20
      : width < 1024
      ? 40
      : 56;
}

abstract final class AppDurations {
  static const standard = Duration(milliseconds: 500);
}

abstract final class AppBreakpoints {
  static bool desktop(double width, double scale) =>
      width >= 1024 && scale <= 1.25;
}

bool desktop(BuildContext c) => AppBreakpoints.desktop(
  MediaQuery.sizeOf(c).width,
  MediaQuery.textScalerOf(c).scale(1),
);
Duration motion(BuildContext c) =>
    MediaQuery.disableAnimationsOf(c) ? Duration.zero : AppDurations.standard;
TextStyle title(double size) => TextStyle(
  fontSize: size,
  height: 1.18,
  fontWeight: FontWeight.w600,
  letterSpacing: -size * .032,
);
const label = TextStyle(
  fontSize: 12,
  letterSpacing: 1.1,
  fontWeight: FontWeight.w500,
);
const gap = SizedBox(height: 24), small = SizedBox(height: 12);
Widget stack(List<Widget> children) => Column(
  mainAxisSize: MainAxisSize.min,
  crossAxisAlignment: CrossAxisAlignment.start,
  children: children,
);
Widget panel(BuildContext c, Widget child, {double padding = 24}) {
  final theme = Theme.of(c).colorScheme;
  return Container(
    width: double.infinity,
    padding: EdgeInsets.all(padding),
    decoration: BoxDecoration(
      color: theme.surface,
      borderRadius: BorderRadius.circular(24),
      border: Border.all(color: theme.outlineVariant),
      boxShadow: const [
        BoxShadow(
          color: Color(0x0918181b),
          blurRadius: 36,
          offset: Offset(0, 12),
        ),
      ],
    ),
    child: child,
  );
}

Widget split(BuildContext c, Widget a, Widget b, {bool center = false}) =>
    desktop(c)
    ? Row(
        crossAxisAlignment: center
            ? CrossAxisAlignment.center
            : CrossAxisAlignment.start,
        children: [
          Expanded(flex: center ? 7 : 6, child: a),
          const SizedBox(width: 56),
          Expanded(flex: center ? 5 : 6, child: b),
        ],
      )
    : stack([a, const SizedBox(height: 40), b]);

abstract final class AboutStyle {
  static const gradient = LinearGradient(
    colors: [Color(0xff097ab7), Color(0xff8249bd), Color(0xffce246f)],
  );
  static const radius = BorderRadius.all(Radius.circular(12));
  static const shadow = [
    BoxShadow(color: Color(0x20173560), blurRadius: 28, offset: Offset(0, 10)),
  ];
  static Color accent(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark
      ? const Color(0xff65d8ff)
      : const Color(0xff0078ad);
}
