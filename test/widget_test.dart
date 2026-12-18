import 'package:hungle_portfolio/l10n/localization.dart';
import "package:flutter/services.dart";
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:hungle_portfolio/main.dart';
import 'package:hungle_portfolio/app/theme.dart';
import 'package:hungle_portfolio/data/content.dart';
import 'package:hungle_portfolio/features/portfolio/page.dart';

void main() {
  final en = lookupAppLocalizations(const Locale('en'));
  final englishProjects = projects(en);
  final englishRoles = roles(en);
  test('Unique rooms, screenshots and anchor fallback', () {
    expect(
      englishProjects.map((p) => p.id).toSet().length,
      englishProjects.length,
    );
    expect(
      englishProjects
          .expand((p) => p.screens)
          .map((s) => s.image)
          .toSet()
          .length,
      16,
    );
    expect(sectionIndex(Uri.parse('/?section=oops')), 0);
    expect(sectionIndex(Uri.parse('/?section=projects')), 1);
    expect(AppBreakpoints.desktop(1024, 1), isTrue);
    expect(AppBreakpoints.desktop(1024, 2), isFalse);
  });
  testWidgets('Resize, open mobile menu and return via footer', (tester) async {
    final router = createRouter();
    addTearDown(router.dispose);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(Studio(router: router));
    for (final (w, h) in [
      (1920, 1080),
      (1440, 900),
      (1280, 800),
      (1024, 768),
      (768, 1024),
      (430, 932),
      (390, 844),
      (375, 812),
      (320, 568),
    ]) {
      tester.view.physicalSize = Size(w.toDouble(), h.toDouble());
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(
        find.byTooltip('Navigation'),
        w < 1024 ? findsOneWidget : findsNothing,
      );
    }
    expect(find.text('Get in touch'), findsOneWidget);
    await tester.tap(find.text('VI'));
    await tester.pumpAndSettle();
    expect(find.text('Liên hệ ngay'), findsOneWidget);
    expect(find.byTooltip('Điều hướng'), findsOneWidget);
    await tester.tap(find.text('EN'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Navigation'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Contact').last);
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Back to top ↑'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Back to top ↑'));
    await tester.pumpAndSettle();
    expect(find.text('I’m a').hitTestable(), findsOneWidget);
  });

  testWidgets('Mobile preview, room, lightbox and return', (tester) async {
    final router = createRouter();
    addTearDown(router.dispose);
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(Studio(router: router));
    await tester.pumpAndSettle();
    Future<void> press(Finder target) async {
      await tester.ensureVisible(target);
      await tester.pumpAndSettle();
      await tester.tap(target);
      await tester.pumpAndSettle();
    }

    await press(find.byTooltip('Toggle theme'));
    expect(
      Theme.of(tester.element(find.byType(Scaffold))).brightness,
      Brightness.dark,
    );
    await press(find.text('FinFlow').first);
    await press(find.text('Open project →'));
    await press(find.text('VI'));
    expect(find.text('Ảnh chụp màn hình ứng dụng'), findsOneWidget);
    expect(find.text('Tổng quan Danh mục'), findsOneWidget);
    await press(find.text('EN'));
    await press(find.text(englishProjects.first.screens.first.title));
    await press(find.byTooltip('Next image'));
    expect(find.text('2 / 4'), findsOneWidget);
    await press(find.byType(CloseButton));
    await press(find.text('←  Project gallery'));
    expect(find.text('FinFlow'), findsOneWidget);
  });
  testWidgets('Keyboard focus, large text and reduced motion', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(320, 568);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.build(false),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const MediaQuery(
          data: MediaQueryData(
            size: Size(320, 568),
            textScaler: TextScaler.linear(1.5),
            disableAnimations: true,
          ),
          child: PortfolioPage(section: 0),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pump(const Duration(seconds: 5));
    expect(FocusManager.instance.primaryFocus?.hasPrimaryFocus, isTrue);
    expect(find.text(englishRoles.first), findsWidgets);
    expect(find.text(englishRoles[1]), findsNothing);
    expect(tester.takeException(), isNull);
  });
}
