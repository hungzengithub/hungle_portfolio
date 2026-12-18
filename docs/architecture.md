# Architecture

Studio owns light and dark themes. GoRouter maps /#/?section=projects to the gallery and /#/projects/finflow to a standalone room. Manual scrolling changes the active section indicator. PortfolioPage owns the scroll controller. Gallery animates each door with a perspective matrix around its left edge. Room owns the screenshot dialog.

Const records in lib/data/content.dart describe the demo projects. The gallery images were rendered from the supplied HTML using Chrome and Tailwind 3.4.17 at double resolution. The live app uses Flutter widgets and local PNG assets. Contact validates input and opens a mailto draft using url_launcher. Sending requires a configured mail client.

Studio starts with English and owns the current locale. Flutter localization delegates rebuild dependent widgets on language changes. Project routes resolve stable ids against localized records. Source messages live in app_en.arb and translations in app_vi.arb.
