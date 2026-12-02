# Web release and deployment

The canonical site is https://nabinstha2.github.io/. The separate planned domain is reserved for a future migration. Pushing main triggers the GitHub Pages workflow.

GitHub Pages serves HSTS but does not consume the bundled Netlify/Cloudflare Pages `_headers` file. The shell therefore also sets a document CSP and referrer policy. The script policy allows same-origin scripts and Wasm compilation for CanvasKit. JSON-LD supplies structured data. Framing restrictions, MIME sniffing protection and device permissions require response headers on a configurable host or proxy. Only the static profile uses a default-deny resource policy. Validate renderer/font loading when changing these policies.

## Build

Use Flutter 3.50.1 / Dart 3.14.0 to match the release environment. The dependency
minimum is Flutter 3.50.1 / Dart 3.14.0. Keep `pubspec.lock` committed.

```sh
flutter pub get
dart run tool/build_web_release.dart
```

The release command generates metadata, resolves the locked dependencies,
analyzes code and builds optimized web output with locally served CanvasKit.
Errors and warnings stop the release; existing informational style notices
remain visible. It also checks that the expected release files exist.
It does not run tests, launch a browser or deploy anything.
Invalid deployment arguments are rejected before generated metadata is changed.
The release command also sets the 404 page's home link to the deployment base,
so it works at nested missing URLs and in subdirectory deployments.

Upload only the contents of `build/web`, not the repository. This includes the
corrected PDF, official screenshots, icons and the lightweight HTML profile.
The old portrait and original PDF remain in the repository but are not bundled.
Font fallback can still contact Google's font service for unbundled glyphs;
self-hosted CanvasKit does not imply a completely offline application.

For subdirectory hosting, before a live URL is configured:

```sh
dart run tool/build_web_release.dart --base-href=/portfolio/
```

Do not move a root-path build into a subdirectory without rebuilding it. Once
`url` is configured, its path determines the base href and must match any override.

## Hosting requirements

Use HTTPS and upload a complete release atomically where the host supports it.
Keep the previous complete release for rollback; do not mix files from builds.

Configure rules in this order (relative to the deployment base path):

1. Serve existing files and assets directly. Missing `.js`, `.wasm`, image and
   PDF requests must return 404, never `index.html` with status 200.
2. Internally rewrite the known Flutter routes to `index.html` with status 200:
   `/`, `/about`, `/experience`, `/skills`, `/projects`, `/education`, `/contact`
   and the real `/project_details/<project name>` paths generated in
   `web/portfolio-metadata.js`. Preserve the visitor's URL; do not redirect it.
3. Return `404.html` with HTTP status 404 for unknown paths. This standalone
   page deliberately needs no CSS/JS/relative assets, so nested missing URLs work.

If a host only supports a catch-all SPA rewrite, direct navigation will work,
but unknown URLs may be soft 404s. The Flutter error page uses `noindex`; it
cannot change the HTTP response status. Prefer precise route rewrites when the
host allows them. Configure host-specific files after choosing the provider.

Serve JavaScript with its correct MIME type and `.wasm` as `application/wasm`.
Enable Brotli/gzip compression where supported. Set these response headers:

| Header | Value / policy |
| --- | --- |
| `X-Content-Type-Options` | `nosniff` |
| `Referrer-Policy` | `strict-origin-when-cross-origin` |
| `X-Frame-Options` | `DENY`, unless you intentionally allow embedding |
| `Permissions-Policy` | `camera=(), microphone=(), geolocation=()` |
| `Cache-Control` | `no-cache` for HTML, JS, metadata, manifests, robots and sitemap |
| Asset caching | Use revalidation for unversioned PDF, images, fonts and Wasm too; do not mark their unchanged filenames immutable |

The suggested policies do not enable analytics or tracking. Do not enable a
strict CSP or cross-origin isolation blindly: Flutter's scripts, WebAssembly,
worker and font requirements must be considered for the selected renderer.
The release uses the standard JavaScript build; no multithreaded Wasm headers
are required. No offline service worker is configured by this portfolio.

If migrating an older deployment with a service worker, clear that worker's
registration/caches as part of the migration plan so it cannot serve stale code.

## Activate the domain later

Once you control `nabinshre.com.np`, connect it in your chosen host, configure
the provider's DNS records, and wait for HTTPS to work. Then set:

```json
{
  "url": "https://nabinshre.com.np/",
  "plannedUrl": "https://nabinshre.com.np/"
}
```

Rebuild and redeploy. The generator will include canonical/OG URLs and a sitemap.
Choose the non-www hostname as canonical and configure a permanent redirect
from www only if you also control and configure that hostname. For subdirectory
hosting, the host-level `/robots.txt` must reference the deployed sitemap.
Submit the sitemap to Search Console after launch; indexing is not guaranteed.

## Final launch checks

The release build checks compilation and file presence, not live hosting.
Before sharing with recruiters, confirm on the deployed URL that direct project
links and refreshes work, the PDF opens, contact links work, unknown paths have
the intended response, and mobile navigation/scrolling remain usable. No browser
automation is included. Keep education and resume content current and complete
the contribution worksheet when the missing facts are available.

References: [Flutter web deployment](https://docs.flutter.dev/deployment/web)
and [Flutter initialization](https://docs.flutter.dev/platform-integration/web/initialization).
