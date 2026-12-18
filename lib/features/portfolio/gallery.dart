import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../app/theme.dart';
import '../../data/content.dart';
import '../../l10n/localization.dart';
import 'room.dart';

export 'room.dart' show Room;

Color doorColor(Project p) =>
    Color(int.parse(p.doorColor.substring(1), radix: 16) | 0xff000000);

class Gallery extends StatefulWidget {
  const Gallery({super.key});
  @override
  State<Gallery> createState() => _GalleryState();
}

class _GalleryState extends State<Gallery> {
  int? selected, opening;
  Future<void> enter(int i) async {
    if (opening != null) return;
    setState(() {
      opening = i;
      selected = i;
    });
    await Future<void>.delayed(motion(context));
    if (!mounted) return;
    context.go('/projects/${projects(context.l10n)[i].id}');
  }

  void preview(int? i) {
    if (opening == null) setState(() => selected = i);
  }

  @override
  Widget build(BuildContext context) {
    final wide = desktop(context);
    final project = selected == null ? null : projects(context.l10n)[selected!];
    final summary = ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 780),
      child: AnimatedSize(
        duration: motion(context),
        child: project == null
            ? Padding(
                padding: EdgeInsets.all(24),
                child: Text(context.l10n.ready),
              )
            : panel(
                context,
                stack([
                  Text(project.name, style: title(24)),
                  small,
                  Text(project.shortDesc),
                  small,
                  for (final line in project.bullets) Text('•  $line'),
                  if (!wide) ...[
                    gap,
                    FilledButton(
                      onPressed: () => enter(selected!),
                      child: Text(context.l10n.openDoor),
                    ),
                  ] else ...[
                    small,
                    Text(context.l10n.enterDoor),
                  ],
                ]),
              ),
      ),
    );
    return Column(
      children: [
        Text(
          context.l10n.galleryLabel,
          style: label,
          textAlign: TextAlign.center,
        ),
        small,
        Text(
          context.l10n.galleryTitle,
          style: title(wide ? 48 : 32),
          textAlign: TextAlign.center,
        ),
        small,
        Text(
          wide ? context.l10n.hoverHint : context.l10n.tapHint,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 44),
        Stack(
          alignment: Alignment.center,
          children: [
            AnimatedScale(
              scale: opening == null ? 1 : 1.28,
              alignment: Alignment(((opening ?? 0) - 1.5) * .42, 0),
              duration: motion(context),
              curve: Curves.easeInCubic,
              child: MouseRegion(
                onExit: (_) {
                  if (wide) preview(null);
                },
                child: LayoutBuilder(
                  builder: (_, box) {
                    final count = box.maxWidth >= 680 ? 4 : 2;
                    final width = ((box.maxWidth - 16 * (count - 1)) / count)
                        .clamp(80.0, 210.0);
                    return Wrap(
                      alignment: WrapAlignment.center,
                      spacing: 16,
                      runSpacing: 24,
                      children: [
                        for (final (i, p) in projects(context.l10n).indexed)
                          SizedBox(
                            width: width,
                            child: AnimatedOpacity(
                              duration: motion(context),
                              opacity: wide && selected != null && selected != i
                                  ? 0.55
                                  : 1,
                              child: TextButton(
                                style: TextButton.styleFrom(
                                  padding: const EdgeInsets.all(4),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  overlayColor: Colors.transparent,
                                ),
                                onHover: (v) {
                                  if (wide && v) preview(i);
                                },
                                onFocusChange: (v) {
                                  if (v) {
                                    preview(i);
                                  } else if (wide && selected == i) {
                                    preview(null);
                                  }
                                },
                                onPressed: () => wide ? enter(i) : preview(i),
                                child: Column(
                                  children: [
                                    _Door(
                                      i,
                                      opening == i
                                          ? 1.53
                                          : selected == i
                                          ? 1.02
                                          : 0,
                                    ),
                                    small,
                                    Text(p.name, style: title(16)),
                                    Text(
                                      p.category,
                                      style: const TextStyle(fontSize: 12),
                                      textAlign: TextAlign.center,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                      ],
                    );
                  },
                ),
              ),
            ),
            if (wide && project != null && opening == null)
              Align(
                alignment: selected! < 2
                    ? Alignment.centerRight
                    : Alignment.centerLeft,
                child: FractionallySizedBox(
                  widthFactor: .48,
                  child: IgnorePointer(child: summary),
                ),
              ),
          ],
        ),
        if (!wide) ...[gap, summary],
      ],
    );
  }
}

class _Door extends StatelessWidget {
  const _Door(this.index, this.angle);
  final int index;
  final double angle;
  @override
  Widget build(BuildContext context) {
    final p = projects(context.l10n)[index];
    final color = doorColor(p);
    const brass = Color(0xffe2b87a);
    const arch = BorderRadius.vertical(top: Radius.circular(200));
    final molding = Border.all(color: Colors.white24, width: 2);
    return AspectRatio(
      aspectRatio: .595,
      child: DecoratedBox(
        decoration: const BoxDecoration(
          borderRadius: arch,
          boxShadow: [
            BoxShadow(
              color: Color(0x38171310),
              blurRadius: 18,
              offset: Offset(0, 10),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: arch,
          child: Stack(
            fit: StackFit.expand,
            children: [
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    colors: [Colors.white, color],
                    radius: .8,
                  ),
                ),
                child: Center(
                  child: FractionallySizedBox(
                    widthFactor: .57,
                    child: phone(p.screens.first),
                  ),
                ),
              ),
              TweenAnimationBuilder<double>(
                duration: motion(context),
                curve: Curves.easeOutCubic,
                tween: Tween(end: angle),
                builder: (_, v, child) => Transform(
                  alignment: Alignment.centerLeft,
                  transform: Matrix4.identity()
                    ..setEntry(3, 2, -.0016)
                    ..rotateY(v),
                  child: child,
                ),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: arch,
                    border: Border.all(color: Colors.black26, width: 5),
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Color.lerp(color, Colors.white, .08)!,
                        Color.lerp(color, Colors.black, .2)!,
                      ],
                    ),
                  ),
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: Padding(
                          padding: const EdgeInsets.all(10),
                          child: Column(
                            children: [
                              Expanded(
                                flex: 6,
                                child: Container(
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    borderRadius: arch,
                                    border: molding,
                                  ),
                                  child: Container(
                                    margin: const EdgeInsets.all(5),
                                    padding: const EdgeInsets.all(6),
                                    decoration: BoxDecoration(
                                      color: brass,
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: FittedBox(
                                      child: Text(
                                        '0${index + 1} • ${p.name.toUpperCase()}',
                                        style: const TextStyle(
                                          fontSize: 11,
                                          fontWeight: FontWeight.bold,
                                          color: Color(0xff402a17),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              gap,
                              Expanded(
                                flex: 3,
                                child: Container(
                                  decoration: BoxDecoration(border: molding),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const Align(
                        alignment: Alignment(.82, .28),
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: RadialGradient(
                              center: Alignment.topLeft,
                              colors: [Colors.white, brass, Color(0xff976427)],
                            ),
                            boxShadow: [
                              BoxShadow(blurRadius: 4, offset: Offset(1, 3)),
                            ],
                          ),
                          child: SizedBox.square(dimension: 16),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
