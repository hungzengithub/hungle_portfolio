import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../app/theme.dart';
import '../../data/content.dart';
import '../../l10n/localization.dart';
import 'profile.dart';

class Intro extends StatelessWidget {
  const Intro(this.navigate, {super.key});
  final ValueChanged<int> navigate;
  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final wide = desktop(context);
    final width = MediaQuery.sizeOf(context).width;
    final size = wide
        ? (width * .067).clamp(66.0, 88.0)
        : (width * .14).clamp(42.0, 68.0);
    return split(
      context,
      stack([
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
          decoration: BoxDecoration(
            border: Border.all(color: colors.outlineVariant),
            borderRadius: BorderRadius.circular(32),
          ),
          child: Wrap(
            spacing: 10,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              const DecoratedBox(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xff00a7dc),
                  boxShadow: [
                    BoxShadow(color: Color(0x3000a7dc), spreadRadius: 4),
                  ],
                ),
                child: SizedBox.square(dimension: 9),
              ),
              Text(
                l.availability,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
        gap,
        Text(
          l.greeting,
          style: TextStyle(
            color: colors.onSurfaceVariant,
            fontSize: wide ? 29 : 23,
            fontWeight: FontWeight.w300,
          ),
        ),
        small,
        Text(
          l.aboutName,
          semanticsLabel: l.fullName,
          style: title(size)
              .copyWith(height: 1.08, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 16),
        const _Role(),
        gap,
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 530),
          child: Text(
            l.bio,
            style: TextStyle(
              fontSize: 16,
              height: 1.65,
              color: colors.onSurfaceVariant,
            ),
          ),
        ),
        gap,
        const _Skills(),
        gap,
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            DecoratedBox(
              decoration: const BoxDecoration(
                gradient: AboutStyle.gradient,
                borderRadius: AboutStyle.radius,
              ),
              child: FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  foregroundColor: Colors.white,
                  shape: const RoundedRectangleBorder(
                    borderRadius: AboutStyle.radius,
                  ),
                ),
                onPressed: () => navigate(1),
                label: Text(l.explore),
                iconAlignment: IconAlignment.end,
                icon: const Icon(Icons.arrow_forward_rounded, size: 18),
              ),
            ),
            OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                shape: const RoundedRectangleBorder(
                  borderRadius: AboutStyle.radius,
                ),
              ),
              onPressed: () => navigate(3),
              label: Text(l.contactNow),
              iconAlignment: IconAlignment.end,
              icon: const Icon(Icons.chat_bubble_outline_rounded, size: 16),
            ),
          ],
        ),
        small,
        Wrap(
          spacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(l.followMe, style: TextStyle(color: colors.onSurfaceVariant)),
            for (final (name, url) in socials)
              TextButton.icon(
                onPressed: () => launchUrl(Uri.parse(url)),
                icon: const Icon(Icons.north_east, size: 15),
                label: Text(name),
              ),
          ],
        ),
      ]),
      const Profile(),
      center: true,
    );
  }
}

class _Skills extends StatelessWidget {
  const _Skills();
  static const colors = [
    Color(0xff0078b9),
    Color(0xff9a38aa),
    Color(0xffb64a0a),
    Color(0xff00798c),
    Color(0xff097751),
    Color(0xff6644c9),
  ];
  @override
  Widget build(BuildContext context) => Wrap(
    spacing: 8,
    runSpacing: 8,
    children: [
      for (final (i, name) in aboutSkills.indexed)
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 7),
          decoration: BoxDecoration(
            color: colors[i % colors.length],
            borderRadius: BorderRadius.circular(24),
          ),
          child: Text(
            name,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 12,
              color: Colors.white,
            ),
          ),
        ),
    ],
  );
}

class _Role extends StatefulWidget {
  const _Role();
  @override
  State<_Role> createState() => _RoleState();
}

class _RoleState extends State<_Role> {
  Timer? timer;
  int index = 0;
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    timer?.cancel();
    if (!MediaQuery.disableAnimationsOf(context)) {
      final roleCount = roles(context.l10n).length;
      timer = Timer.periodic(
        const Duration(seconds: 4),
        (_) => setState(() => index = (index + 1) % roleCount),
      );
    }
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final style = title(desktop(context) ? 29 : 21)
        .copyWith(fontWeight: FontWeight.bold);
    final accent = AboutStyle.accent(context);
    return Wrap(
      spacing: 8,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(context.l10n.rolePrefix, style: style),
        AnimatedSwitcher(
          duration: motion(context),
          child: Text(
            roles(context.l10n)[index],
            key: ValueKey(index),
            style: style.copyWith(color: accent),
          ),
        ),
        ExcludeSemantics(
          child: Container(height: style.fontSize, width: 2, color: accent),
        ),
      ],
    );
  }
}
