import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'app/theme.dart';
import 'data/content.dart';
import 'features/portfolio/gallery.dart';
import 'features/portfolio/page.dart';
import 'l10n/localization.dart';

GoRouter createRouter() => GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (_, state) => PortfolioPage(section: sectionIndex(state.uri)),
    ),
    GoRoute(
      path: '/projects/:id',
      builder: (context, state) {
        final id = state.pathParameters['id'];
        final project = projects(context.l10n)
            .where((p) => p.id == id)
            .firstOrNull;
        return project == null
            ? const PortfolioPage(section: 1)
            : Room(project, key: ValueKey(id));
      },
    ),
  ],
  onException: (_, _, router) => router.go('/'),
);
void main() => runApp(Studio(router: createRouter()));

class Studio extends StatefulWidget {
  const Studio({required this.router, super.key});
  final GoRouter router;
  static void toggle(BuildContext c) =>
      c.findAncestorStateOfType<_StudioState>()?.toggle();
  @override
  State<Studio> createState() => _StudioState();
}

class _StudioState extends State<Studio> {
  Locale locale = const Locale('en');
  bool dark = false;
  void toggle() => setState(() => dark = !dark);
  @override
  Widget build(BuildContext context) => LanguageScope(
    change: (value) => setState(() => locale = value),
    child: MaterialApp.router(
      locale: locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      debugShowCheckedModeBanner: false,
      onGenerateTitle: (context) => context.l10n.appTitle,
      theme: AppTheme.build(false),
      darkTheme: AppTheme.build(true),
      themeMode: dark ? ThemeMode.dark : ThemeMode.light,
      routerConfig: widget.router,
    ),
  );
}
