import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../app/theme.dart';
import '../../data/content.dart';
import '../../l10n/localization.dart';

class Contact extends StatefulWidget {
  const Contact({super.key});
  @override
  State<Contact> createState() => _ContactState();
}

class _ContactState extends State<Contact> {
  final form = GlobalKey<FormState>();
  List<String> get fields => [
    context.l10n.nameField,
    context.l10n.emailField,
    context.l10n.messageField,
  ];
  final values = ['', '', ''];
  void notify(String message) {
    if (mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(message)));
    }
  }

  Future<void> compose() async {
    if (!form.currentState!.validate()) return;
    form.currentState!.save();
    final uri = Uri(
      scheme: 'mailto',
      path: email,
      query:
          'subject=${Uri.encodeComponent(context.l10n.subject(values.first))}&body=${Uri.encodeComponent("${values.last}\n\n${values[0]} · ${values[1]}")}',
    );
    try {
      if (await launchUrl(uri, webOnlyWindowName: '_self')) return;
    } catch (_) {
      /* Fall back to the displayed address. */
    }
    if (mounted) notify(context.l10n.fallback(email));
  }

  @override
  Widget build(BuildContext context) => split(
    context,
    stack([
      Text(context.l10n.contactLabel, style: label),
      small,
      Text(context.l10n.contactTitle, style: title(36)),
      gap,
      Text(context.l10n.contactBody),
      gap,
      Text(context.l10n.directEmail),
      small,
      OutlinedButton(
        onPressed: () async {
          try {
            await Clipboard.setData(const ClipboardData(text: email));
            if (context.mounted) notify(context.l10n.copied);
          } catch (_) {
            if (context.mounted) notify(context.l10n.copyError(email));
          }
        },
        child: Text(context.l10n.copyEmail(email)),
      ),
      gap,
      Text(context.l10n.location),
      Wrap(
        children: [
          for (final (name, url) in socials)
            TextButton(
              onPressed: () => launchUrl(Uri.parse(url)),
              child: Text('$name ↗'),
            ),
        ],
      ),
    ]),
    panel(
      context,
      Form(
        key: form,
        child: stack([
          for (final (i, field) in fields.indexed) ...[
            TextFormField(
              decoration: InputDecoration(labelText: field),
              maxLines: i == 2 ? 5 : 1,
              keyboardType: i == 1 ? TextInputType.emailAddress : null,
              onSaved: (v) => values[i] = v!.trim(),
              validator: (v) => v == null || v.trim().isEmpty
                  ? context.l10n.requiredField
                  : i == 1 &&
                        !RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
                            .hasMatch(v.trim())
                  ? context.l10n.invalidEmail
                  : null,
            ),
            gap,
          ],
          FilledButton(onPressed: compose, child: Text(context.l10n.compose)),
          small,
          Text(context.l10n.reviewDraft),
        ]),
      ),
    ),
  );
}
