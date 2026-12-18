# Static deployment

Verify the demo metrics and email and replace generic social links first. Add an absolute HTTPS og:image for the final domain. Run flutter build web --release and upload the contents of build/web to an HTTPS static host. For a subdirectory add --base-href /portfolio/ and publish there. Revalidate HTML and bootstrap scripts on each release.

Hash routes require no server rewrite. Test direct loads, reload, back and forward at /#/?section=projects. Check CanvasKit and font network access. Flutter draws most text on a canvas and hash sections share metadata. Indexing and link previews are limited. Provide static HTML landing pages for search-critical content and verify previews separately.
