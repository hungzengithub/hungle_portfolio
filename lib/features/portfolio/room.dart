import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

import '../../app/theme.dart';
import '../../data/content.dart';
import '../../l10n/localization.dart';

Widget phone(Screen s) => AspectRatio(
  aspectRatio: 250 / 510,
  child: Container(
    decoration: BoxDecoration(
      color: Colors.black,
      borderRadius: BorderRadius.circular(26),
    ),
    padding: const EdgeInsets.all(5),
    child: ClipRRect(
      borderRadius: BorderRadius.circular(21),
      child: Image.asset(
        'assets/gallery/${s.image}.png',
        fit: BoxFit.cover,
        semanticLabel: s.title,
        errorBuilder: (_, _, _) =>
            const Icon(Icons.broken_image, color: Colors.white),
      ),
    ),
  ),
);

class Room extends StatelessWidget {
  const Room(this.project, {super.key});
  final Project project;
  Widget metrics(List<Metric> list) => Wrap(
    spacing: 24,
    runSpacing: 16,
    children: [
      for (final m in list)
        stack([Text(m.value, style: title(22)), Text(m.label)]),
    ],
  );
  @override
  Widget build(BuildContext context) {
    final p = project;
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: TextButton(
          onPressed: () => context.go('/?section=projects'),
          child: Text(context.l10n.backGallery),
        ),
        actions: [
          const LanguageButton(),
          PopupMenuButton<Project>(
            tooltip: context.l10n.switchProject,
            onSelected: (other) => context.go('/projects/${other.id}'),
            itemBuilder: (_) => [
              for (final other in projects(context.l10n))
                PopupMenuItem(value: other, child: Text(other.name)),
            ],
          ),
        ],
      ),
      body: SingleChildScrollView(
        primary: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: AppSpacing.maxWidth),
            child: Padding(
              padding: EdgeInsets.all(
                AppSpacing.gutter(MediaQuery.sizeOf(context).width),
              ),
              child: SelectionArea(
                child: stack([
                  Text(
                    '${p.category}   /   ${p.platforms.join(" · ")}',
                    style: label,
                  ),
                  small,
                  Text(p.name, style: title(44)),
                  small,
                  Text(p.shortDesc, style: title(20)),
                  gap,
                  Text('${p.role}   •   ${p.timeline}'),
                  gap,
                  metrics(p.stats),
                  gap,
                  const Divider(),
                  gap,
                  Text(context.l10n.screenshots, style: title(26)),
                  gap,
                  LayoutBuilder(
                    builder: (_, box) {
                      final count = box.maxWidth >= 850 ? 4 : 2;
                      return Wrap(
                        spacing: 16,
                        runSpacing: 16,
                        children: [
                          for (final (i, s) in p.screens.indexed)
                            SizedBox(
                              width: (box.maxWidth - 16 * (count - 1)) / count,
                              child: TextButton(
                                onPressed: () => showDialog<void>(
                                  context: context,
                                  builder: (_) => _Viewer(p, i),
                                ),
                                child: Column(
                                  children: [
                                    phone(s),
                                    small,
                                    Text(s.title, textAlign: TextAlign.center),
                                  ],
                                ),
                              ),
                            ),
                        ],
                      );
                    },
                  ),
                  gap,
                  split(
                    context,
                    stack([
                      Text(context.l10n.challenge, style: title(26)),
                      small,
                      Text(p.problem),
                      gap,
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          for (final tech in p.techStack)
                            Chip(label: Text(tech)),
                        ],
                      ),
                    ]),
                    stack([
                      Text(context.l10n.solution, style: title(26)),
                      small,
                      for (final line in p.solution) ...[
                        Text('•   $line'),
                        small,
                      ],
                    ]),
                  ),
                  gap,
                  Text(context.l10n.results, style: title(26)),
                  gap,
                  metrics(p.results),
                  gap,
                ]),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Viewer extends StatefulWidget {
  const _Viewer(this.project, this.start);
  final Project project;
  final int start;
  @override
  State<_Viewer> createState() => _ViewerState();
}

class _ViewerState extends State<_Viewer> {
  late int index = widget.start;
  void move(int by) =>
      setState(() => index = (index + by) % widget.project.screens.length);
  @override
  Widget build(BuildContext context) {
    final s = widget.project.screens[index];
    return CallbackShortcuts(
      bindings: {
        const SingleActivator(LogicalKeyboardKey.arrowLeft): () => move(-1),
        const SingleActivator(LogicalKeyboardKey.arrowRight): () => move(1),
      },
      child: Focus(
        autofocus: true,
        child: Dialog(
          insetPadding: const EdgeInsets.all(12),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        tooltip: context.l10n.previousImage,
                        onPressed: () => move(-1),
                        icon: const Icon(Icons.chevron_left),
                      ),
                      Text('${index + 1} / ${widget.project.screens.length}'),
                      IconButton(
                        tooltip: context.l10n.nextImage,
                        onPressed: () => move(1),
                        icon: const Icon(Icons.chevron_right),
                      ),
                      CloseButton(onPressed: () => Navigator.pop(context)),
                    ],
                  ),
                  Expanded(
                    child: GestureDetector(
                      onHorizontalDragEnd: (d) =>
                          move((d.primaryVelocity ?? 0) > 0 ? -1 : 1),
                      child: Center(child: phone(s)),
                    ),
                  ),
                  small,
                  ConstrainedBox(
                    constraints: BoxConstraints(
                      maxHeight: MediaQuery.sizeOf(context).height * .28,
                    ),
                    child: SingleChildScrollView(
                      child: Text(
                        '${s.title}\n${s.caption}',
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
