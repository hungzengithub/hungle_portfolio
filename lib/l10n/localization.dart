import 'package:material_ui/material_ui.dart';

import 'generated/app_localizations.dart';
export 'generated/app_localizations.dart';

extension LocalizedContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}

class LanguageButton extends StatelessWidget {
  const LanguageButton({super.key});
  @override
  Widget build(BuildContext context) {
    final target = Localizations.localeOf(context).languageCode == 'en'
        ? 'vi'
        : 'en';
    return Tooltip(
      message: context.l10n.language,
      child: TextButton(
        style: TextButton.styleFrom(
          minimumSize: const Size(48, 48),
          padding: const EdgeInsets.symmetric(horizontal: 6),
        ),
        onPressed: () => context
            .findAncestorWidgetOfExactType<LanguageScope>()
            ?.change(Locale(target)),
        child: Text(target.toUpperCase()),
      ),
    );
  }
}

class LanguageScope extends StatelessWidget {
  const LanguageScope({required this.change, required this.child, super.key});
  final ValueChanged<Locale> change;
  final Widget child;
  @override
  Widget build(BuildContext context) => child;
}
