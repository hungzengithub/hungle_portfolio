# Developer Portfolio

Responsive Flutter Web portfolio with English and Vietnamese localization, a studio profile, a hinged door gallery and four project rooms based on the supplied HTML demo.

## Local development

Use Flutter stable with Chrome. Tested with Flutter 3.50.3 and Dart 3.14.3. Run from the directory containing pubspec.yaml.

```sh
flutter pub get
flutter run -d chrome
dart format .
flutter analyze
flutter test
flutter build web --release
```

## Editing

Edit project metadata, employment records, skills and email in lib/data/content.dart. Add a Project with a unique lowercase URL id, hex door color and at least one screen. Supply each Screen.image as a number corresponding to assets/gallery/<number>.png. Reserve 16 for the profile portrait. Update gallery tests when adding images. Review the profile card in lib/features/hero/profile.dart and verify all demo metrics, links and email before release.

lib/app defines shared styles. lib/features contains the hero and portfolio sections. lib/main.dart configures routing. Serve build/web over HTTPS following [deployment](docs/deployment.md). See [architecture](docs/architecture.md), [design](docs/design-system.md) and [roadmap](docs/development-plan.md).

## Localization

English is the default and the source for Flutter gen-l10n. Edit lib/l10n/app_en.arb first and mirror its keys and placeholders in lib/l10n/app_vi.arb. Run flutter gen-l10n and use context.l10n in widgets. Leave lib/l10n/generated untouched. Keep identifiers, URLs, contact data and image references in Dart. Static HTML metadata and loading text are English. Screenshot pixels retain the original demo language. The header language button switches the current session and resets to English on reload.
