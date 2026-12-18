# Contributor instructions

Communicate in Vietnamese. Write English code and documentation. Keep null-safe, formatted widgets in feature folders and editable records in lib/data. Reuse lib/app/theme.dart tokens and prefer Flutter primitives. Check web compatibility and maintenance before adding packages and document their purpose.

Verify 320, 375, 390, 430, 768, 1024, 1280, 1440 and 1920 logical pixel widths, scaled text, keyboard focus and reduced motion. Preserve existing edits and never publish sample claims as real. Update docs alongside changes. Finish with dart format ., flutter analyze, flutter test and flutter build web --release. Inspect desktop and mobile when possible and report any gaps. Do not commit or deploy without a request.

Keep visible copy in lib/l10n/app_en.arb and app_vi.arb. Use typed placeholders and run flutter gen-l10n after edits. Verify both languages on the home and project routes.
