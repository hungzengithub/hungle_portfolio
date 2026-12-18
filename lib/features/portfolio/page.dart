import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/theme.dart';
import '../../data/content.dart';
import '../../l10n/localization.dart';
import '../../main.dart' show Studio;
import '../hero/intro.dart';
import 'contact.dart';
import 'gallery.dart';

const paths = ['home', 'projects', 'experience', 'contact'];
int sectionIndex(Uri uri) {
  final index = paths.indexWhere(
    (s) => s.toLowerCase() == uri.queryParameters['section'],
  );
  return index < 0 ? 0 : index;
}

class PortfolioPage extends StatefulWidget {
  const PortfolioPage({required this.section, super.key});
  final int section;
  @override
  State<PortfolioPage> createState() => _PortfolioPageState();
}

class _PortfolioPageState extends State<PortfolioPage> {
  final anchors = List.generate(paths.length, (_) => GlobalKey());
  final viewport = GlobalKey();
  final scroll = ScrollController();
  int active = 0;
  @override
  void initState() {
    super.initState();
    scroll.addListener(track);
    if (widget.section != 0) jump();
  }

  @override
  void dispose() {
    scroll.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(PortfolioPage old) {
    super.didUpdateWidget(old);
    if (old.section != widget.section) jump();
  }

  void track() {
    final top = (viewport.currentContext!.findRenderObject()! as RenderBox)
        .localToGlobal(Offset.zero)
        .dy;
    final index = anchors.lastIndexWhere(
      (key) =>
          (key.currentContext!.findRenderObject()! as RenderBox)
              .localToGlobal(Offset.zero)
              .dy <=
          top + 48,
    );
    if (index >= 0 && active != index) setState(() => active = index);
  }

  void jump() => WidgetsBinding.instance.addPostFrameCallback((_) {
    if (!mounted) return;
    Scrollable.ensureVisible(
      anchors[widget.section].currentContext!,
      duration: MediaQuery.disableAnimationsOf(context)
          ? Duration.zero
          : AppDurations.standard,
      curve: Curves.easeOutCubic,
    );
  });
  void navigate(int i) {
    if (i == widget.section) {
      jump();
      return;
    }
    context.go(i == 0 ? '/' : '/?section=${paths[i]}');
  }

  Widget frame(Widget child) => Center(
    child: Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.gutter(MediaQuery.sizeOf(context).width),
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: AppSpacing.maxWidth),
        child: child,
      ),
    ),
  );
  @override
  Widget build(BuildContext context) {
    final sections = [
      context.l10n.home,
      context.l10n.projectNav,
      context.l10n.experienceNav,
      context.l10n.contactNav,
    ];
    final wide = desktop(context);
    final dark = Theme.of(context).brightness == Brightness.dark;
    final blocks = [
      Intro(navigate),
      const Gallery(),
      split(
        context,
        stack([
          Text(context.l10n.journey, style: label),
          small,
          Text(context.l10n.workHistory, style: title(32)),
          gap,
          for (final (i, job) in jobs(context.l10n).indexed)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.circle,
                  size: 14,
                  color: doorColor(projects(context.l10n)[i]),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.only(bottom: 32),
                    child: stack([
                      Text(job.$1, style: label),
                      small,
                      Text(job.$2, style: title(20)),
                      Text(job.$3),
                      small,
                      Text(job.$4),
                    ]),
                  ),
                ),
              ],
            ),
        ]),
        stack([
          Text(context.l10n.expertise, style: label),
          small,
          Text(context.l10n.coreSkills, style: title(32)),
          gap,
          for (final skill in skills(context.l10n)) ...[
            panel(
              context,
              stack([
                Text(skill.$1, style: label),
                small,
                Text(skill.$2, style: title(18)),
                small,
                Text(skill.$3),
              ]),
            ),
            small,
          ],
        ]),
      ),
      const Contact(),
    ];
    return Scaffold(
      body: Column(
        children: [
          frame(
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Row(
                children: [
                  Expanded(
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: TextButton(
                        onPressed: () => navigate(0),
                        child: Text(
                          context.l10n.shortName,
                          style: title(20),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                  ),
                  if (wide) ...[
                    for (int i = 0; i < sections.length; i++)
                      TextButton(
                        onPressed: () => navigate(i),
                        child: Text(
                          sections[i],
                          style: TextStyle(
                            decoration: active == i
                                ? TextDecoration.underline
                                : null,
                          ),
                        ),
                      ),
                    const Spacer(),
                  ],
                  const LanguageButton(),
                  if (wide)
                    OutlinedButton(
                      onPressed: () => Studio.toggle(context),
                      child: Text(
                        dark ? context.l10n.dark : context.l10n.light,
                      ),
                    )
                  else ...[
                    IconButton(
                      tooltip: context.l10n.toggleTheme,
                      onPressed: () => Studio.toggle(context),
                      icon: Icon(dark ? Icons.dark_mode : Icons.light_mode),
                    ),
                    PopupMenuButton<int>(
                      tooltip: context.l10n.navigation,
                      icon: const Icon(Icons.menu),
                      initialValue: active,
                      onSelected: navigate,
                      itemBuilder: (_) => [
                        for (int i = 0; i < sections.length; i++)
                          PopupMenuItem(value: i, child: Text(sections[i])),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: LayoutBuilder(
              builder: (_, box) => SingleChildScrollView(
                key: viewport,
                controller: scroll,
                child: SelectionArea(
                  child: Column(
                    children: [
                      for (final (i, block) in blocks.indexed) ...[
                        Container(
                          key: anchors[i],
                          color: i == 0
                              ? Theme.of(context).colorScheme.surface
                              : null,
                          constraints: BoxConstraints(
                            minHeight: i == 3 ? box.maxHeight : 0,
                          ),
                          padding: EdgeInsets.symmetric(
                            vertical: i == 0
                                ? (wide ? 52 : 36)
                                : wide
                                ? 92
                                : 52,
                          ),
                          child: frame(
                            SizedBox(width: double.infinity, child: block),
                          ),
                        ),
                        const Divider(height: 1),
                      ],
                      frame(
                        Wrap(
                          spacing: 24,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            Text(context.l10n.copyright),
                            TextButton(
                              onPressed: () => navigate(0),
                              child: Text(context.l10n.backTop),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
