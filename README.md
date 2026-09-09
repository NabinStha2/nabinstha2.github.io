# Nabin Shrestha — Portfolio

Flutter portfolio preserving the original sage/cream palette, animated text
reveals, full-screen navigation, page transitions, project gallery, and footer.
Professional content comes from `pdf/Resume.pdf`.

The home page leads with software engineering across Flutter, native Android,
and Java backend development. It includes selected work and a concise employment
summary. Desktop navigation provides direct access to work, experience, contact,
and the resume; the original animated full-screen menu remains available.

The project explorer supports full-text search, source and evidence-based
technology filters, a direct project selector, and a gallery/grid switch.
Detail pages include product features, verified implementation notes where
available, official store imagery, source/store links, and project-sharing/contact
actions.

## Run in a browser

Use Flutter 3.41 or newer with Dart 3.11 or newer.

```sh
flutter pub get
flutter run -d chrome
```

Chrome must be installed. Alternatively, run
`flutter run -d web-server --web-port 8080` and open the printed URL.
Android SDK, Android licenses, Xcode, and CocoaPods are not needed for web.

## Validate and build

```sh
flutter analyze
flutter test
dart run tool/generate_web_metadata.dart
flutter build web
```

Serve `build/web` using a static web host. Configure unknown paths to serve
`index.html` so refreshes and direct project links work. For subdirectory hosting,
build with `--base-href /your-subdirectory/`. If the local icon-subsetting process
is killed, try `flutter build web --no-tree-shake-icons` (larger icon fonts).

## Motion, accessibility and SEO

The original slide/wipe style is preserved with overlapping 300ms navigation,
550ms text reveals, steadier menu hover states and a visible current-page state.
Small screens use shorter travel distances; reduced-motion settings remove
route/scroll movement. A native-safe browser media-query bridge also responds
when visitors change their reduced-motion preference while the site is open.
Gallery arrows disable at the boundaries and support
left/right keys while focused. Escape closes the menu and image previews.

`web/profile.html` is a public, fast, printable HTML version containing every
section and verified project link. It works without JavaScript, shares the
portfolio's cream/sage identity, and is linked from the loader and Flutter
footer. Its content, ProfilePage/Person structured data, and runtime route
metadata are generated from `PortfolioData` / `PortfolioMetadata`:

```sh
dart run tool/generate_web_metadata.dart
flutter build web
```

Run the generator after changing portfolio content or metadata and before a
release build; do not hand-edit `web/profile.html`, `web/portfolio-metadata.js`,
`web/robots.txt` or the marked metadata block in `web/index.html`.

Set `url` in `tool/site.json` to your **real HTTPS public URL**, ending with `/`
(include the subdirectory, if any). It is intentionally `null` until confirmed.
The generator then adds canonical URLs, Open Graph URLs and `web/sitemap.xml`.
Do not publish a preview/staging URL as the canonical deployment. On subdirectory
hosting, the host-level `/robots.txt` must reference that sitemap.

Static files (`profile.html`, CSS, JS, PDF, robots and sitemap) must be served
before the SPA fallback. Unknown paths should ideally receive an actual 404
status; the Flutter error view sets `noindex`, but does not control HTTP status.
No domain, analytics IDs, personal metrics or social-preview image is invented.

Flutter's canvas renderer is not equivalent to server-rendered HTML for SEO.
The lightweight profile supplies real headings/text/links; route descriptions
update in JavaScript, so social crawlers that do not run JS can still show the
home metadata for deep links. Per-project social previews require prerendering
or host-side HTML responses. After deployment, validate structured data, inspect
the profile URL in Google Search Console, submit the sitemap and review actual
indexing. Metadata cannot guarantee search rankings.

## Structure

- `lib/app/configs/portfolio_data.dart`: verified profile and portfolio content.
- `lib/app/data/model/portfolio_models.dart`: typed content models.
- `lib/app/configs/data.dart`: compatibility data for original project widgets.
- `lib/app/route/routes.dart`: named pages and direct project-detail links.
- `lib/screens/wrapper.dart`: shared animated navigation shell.
- `lib/screens/`: home, projects, details, experience, and content sections.
- `lib/widgets/`: original-style controls, titles, and scroll reveals.
- `lib/utils/portfolio_actions.dart`: contact links and web resume opening.
- `test/widget_test.dart`: responsive layout and navigation regression tests.

The interface adapts to desktop, tablet, mobile, and short landscape screens.
Scroll reveals honor reduced-motion settings. The resume opens from its bundled
PDF on web without web-only Dart imports.

## Validation status

Previous validation: the web release and five widget tests passed. No tests
were added or run for the subsequent project-link update, as requested.
Before the dependency upgrade, repository-wide analysis reported 124
legacy warnings/style notices and no errors. Android debug validation stops
before app compilation because Gradle 7.6.3 cannot run with the installed Java
25 (`Unsupported class file major version 69`); align the Android Java/Gradle
toolchain before retrying that build.

The animation/SEO update passes dependency resolution, focused analysis of all
changed Dart files, and the web release build. The Android Dart debug bundle
also compiles without Gradle; this checks native isolation but is not a passing
APK build. Local Chrome checks cover navigation/back, project filters, metadata,
unknown routes, mobile menus and the HTML profile at 320–1440px. No unit or
widget tests were added or run for this update.

## Dependency upgrade — 10 September 2026

Dependencies and the lockfile now use the newest releases resolvable with the
installed Flutter 3.41.4 / Dart 3.11.1 SDK, including major updates to BLoC,
GetIt, Font Awesome, animate_do and flutter_lints. Font Awesome social buttons
use the new `FaIconData` / `FaIcon` API. Flutter's native-safe
`flutter_web_plugins/url_strategy.dart` replaces the discontinued `url_strategy`.

`animations` remains at 2.2.0 and `url_launcher_android` at 6.3.30 because
their [newer](https://pub.dev/packages/animations/changelog)
[releases](https://pub.dev/packages/url_launcher_android/changelog) require
Flutter 3.44 / Dart 3.12. Seven other transitive packages remain SDK-pinned.
No dependency overrides or shared Flutter SDK changes were made.

Dependency resolution succeeds and static analysis has no errors; 123 existing
warnings/style notices remain. No tests, browser checks or builds were run for
this dependency-only update. The successful builds documented above predate it.

## Content still needed

- Verified project screenshots and any remaining repository/store links. Nine
  user-supplied destinations are connected across cards and detail pages; 1Sys,
  and the GIS academic project remain unchanged without links.
  The seven linked Play Store apps now use locally bundled official listing
  images. Neutral artwork is retained for other projects; no images are guessed.
  See [image sources](assets/images/store/SOURCES.md).
- Confirm technologies for projects without explicit resume evidence.
- Correct the supplied PDF's embedded email hyperlink: its visible email is
  `nabinstha246@gmail.com`, but its mailto points elsewhere. The website uses
  the visible email; the original PDF is preserved.
- Update the education end date when applicable; it currently follows the resume.
- Replace retained Flutter PNG install/touch icons with approved branding.

Unused sample project images remain on disk but are excluded from the asset
bundle. No analytics or external form service is configured.

## Project content sources

The resume remains the source for professional contributions. Product descriptions
and features were supplemented from the supplied Google Play listings for
[Mero Padhai](https://play.google.com/store/apps/details?id=com.meropadhai.clinchtech),
[Enirman](https://play.google.com/store/apps/details?id=com.theyetilabs.enirman),
[Krishi Connect](https://play.google.com/store/apps/details?id=com.theyetilabs.krishiconnect),
[Nepal EDU](https://play.google.com/store/apps/details?id=com.yetilabs.nepaledu),
[Bhumi Sewa](https://play.google.com/store/apps/details?id=com.theyetilabs.bhumiSewa), and
[Enirman Engineer](https://play.google.com/store/apps/details?id=com.theyetilabs.enirman.site.engineer).
These describe the products, not claims that Nabin implemented every listed feature.
The Rojgar and Moments repositories were subsequently verified on 9 September
2026 using their dependency manifests:
[Moments Flutter client](https://github.com/NabinStha2/Moments/blob/main/pubspec.yaml),
[Moments backend](https://github.com/NabinStha2/Moments/blob/main/backend/package.json),
[Rojgar frontend](https://github.com/NabinStha2/Rojgar/blob/main/frontend/package.json), and
[Rojgar backend](https://github.com/NabinStha2/Rojgar/blob/main/backend/package.json).
Implementation notes describe repository structure/dependencies, not a claim of
sole ownership or measured production outcomes.

## Before sending job applications

- Confirm the current education status and supply an updated resume when needed.
- Add concise personal-contribution notes for your strongest projects: the
  problem, what you implemented, an engineering trade-off, and a supported result.
  Do not add performance numbers without evidence.
- Consider supplying a public Kotlin/Compose or Spring Boot code sample when
  available; the portfolio does not invent repositories for those skills.
- Fix the PDF's embedded email hyperlink noted above.
- On your final hosting domain, check direct project links, resume download,
  email actions, mobile navigation, and the configured SPA fallback.
