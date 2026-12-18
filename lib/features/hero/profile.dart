import 'package:material_ui/material_ui.dart';

import '../../app/theme.dart';
import '../../data/content.dart';
import '../../l10n/localization.dart';

class Profile extends StatelessWidget {
  const Profile({super.key});
  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final scaled = MediaQuery.textScalerOf(context).scale(1) > 1.3;
    final apps = _Metric(releasedApps, l.appsUnit, const Color(0xff147dbb));
    final years = _Metric(yearsExperience, l.yearUnit, const Color(0xffc33883));
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 490),
        child: Column(
          children: [
            AspectRatio(
              aspectRatio: .94,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Align(
                    alignment: const Alignment(0, .25),
                    child: FractionallySizedBox(
                      widthFactor: .71,
                      child: AspectRatio(
                        aspectRatio: 1,
                        child: Container(
                          padding: const EdgeInsets.all(6),
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: SweepGradient(
                              colors: [
                                Color(0xffbd39db),
                                Color(0xffed488e),
                                Color(0xff5989ef),
                                Color(0xffbd39db),
                              ],
                            ),
                            boxShadow: AboutStyle.shadow,
                          ),
                          child: ClipOval(
                            child: Image.asset(
                              'assets/gallery/16.png',
                              fit: BoxFit.cover,
                              filterQuality: FilterQuality.high,
                              semanticLabel: l.fullName,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const Align(
                    alignment: Alignment.topRight,
                    child: FractionallySizedBox(
                      widthFactor: .63,
                      child: _Snippet(),
                    ),
                  ),
                  for (final (x, y, angle, color, icon) in [
                    (-.76, -.22, -.35, 0xff08b579, Icons.terminal),
                    (.74, .33, -.38, 0xff8957f6, Icons.bolt),
                    (-.33, .74, .38, 0xff00a2db, Icons.star_rounded),
                  ])
                    Align(
                      alignment: Alignment(x, y),
                      child: FractionallySizedBox(
                        widthFactor: .105,
                        child: Transform.rotate(
                          angle: angle,
                          child: AspectRatio(
                            aspectRatio: 1,
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                color: Color(color),
                                borderRadius: AboutStyle.radius,
                                boxShadow: AboutStyle.shadow,
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(7),
                                child: FittedBox(
                                  child: Icon(icon, color: Colors.white),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  if (!scaled) ...[
                    Align(alignment: Alignment.bottomLeft, child: apps),
                    Align(alignment: const Alignment(1, .8), child: years),
                  ],
                ],
              ),
            ),
            if (scaled)
              Wrap(spacing: 12, runSpacing: 12, children: [apps, years]),
          ],
        ),
      ),
    );
  }
}

class _Metric extends StatelessWidget {
  const _Metric(this.value, this.caption, this.color);
  final String value, caption;
  final Color color;
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
    decoration: BoxDecoration(
      color: Theme.of(context).colorScheme.surface,
      border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
      borderRadius: AboutStyle.radius,
      boxShadow: AboutStyle.shadow,
    ),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          value,
          style: title(30).copyWith(fontWeight: FontWeight.w800, color: color),
        ),
        Text(caption, style: const TextStyle(fontSize: 13)),
      ],
    ),
  );
}

class _Snippet extends StatelessWidget {
  const _Snippet();
  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: FittedBox(
      child: Container(
        width: 270,
        padding: const EdgeInsets.all(20),
        decoration: const BoxDecoration(
          color: Color(0xf51b2133),
          borderRadius: AboutStyle.radius,
          boxShadow: AboutStyle.shadow,
        ),
        child: stack([
          Row(
            children: [
              for (final color in [0xffff5f57, 0xffffbd2e, 0xff28c840])
                Container(
                  width: 10,
                  height: 10,
                  margin: const EdgeInsets.only(right: 6),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(color),
                  ),
                ),
            ],
          ),
          small,
          const Text.rich(
            TextSpan(
              style: TextStyle(
                fontFamily: 'monospace',
                height: 1.6,
                fontSize: 13,
                color: Color(0xffcc90ff),
              ),
              children: [
                TextSpan(text: 'const developer = {\n'),
                TextSpan(
                  text: "  'name': ",
                  style: TextStyle(color: Color(0xff87cbff)),
                ),
                TextSpan(
                  text: "'Việt Hưng',\n",
                  style: TextStyle(color: Color(0xff56e3bc)),
                ),
                TextSpan(
                  text: "  'skills': ",
                  style: TextStyle(color: Color(0xff87cbff)),
                ),
                TextSpan(
                  text: "['Flutter', 'Dart'],\n",
                  style: TextStyle(color: Color(0xffffcb72)),
                ),
                TextSpan(text: '};'),
              ],
            ),
          ),
        ]),
      ),
    ),
  );
}
