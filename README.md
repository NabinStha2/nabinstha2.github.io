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
actions. Mero Padhai, Enirman, Moments and Rojgar also have structured project
walkthroughs. Personal contributions appear only where supported by the resume;
missing contributions, challenges and outcomes are not invented or shown as
public placeholders. Featured work links directly to these detail pages.

## Run in a browser

Use Flutter 3.50.1 stable with Dart 3.14.0 to reproduce the audited release.

```sh
flutter pub get
flutter run -d chrome --release --no-web-resources-cdn
```

Chrome must be installed. The preview serves CanvasKit locally so that its
scripts satisfy the page's same-origin security policy. Alternatively, run
`flutter run -d web-server --release --no-web-resources-cdn --web-port 8080`
and open the printed URL.
Android SDK, Android licenses, Xcode, and CocoaPods are not needed for web.

## Validate and build

```sh
flutter pub get
dart run tool/build_web_release.dart
```

The release command resolves locked dependencies, generates metadata, runs static
analysis, builds optimized web output with local CanvasKit and checks required
release files. It does not run tests or publish anything. Existing informational
style notices remain visible; errors and warnings stop the release.

Serve `build/web` using a static web host. Serve files directly, rewrite known
Flutter routes to `index.html`, and return a real 404 for unknown paths where the
host supports it. See [deployment instructions](docs/deployment.md) for routing,
cache/security headers, subdirectory hosting, rollback and domain activation.

`nabinshre.com.np` is recorded as the planned domain, not an active deployment.
No domain purchase or DNS changes are required to produce the release artifact.
The canonical URL in `tool/site.json` points to the GitHub Pages site.

### Current release validation — 10 September 2026

The release command completed successfully on Flutter 3.47.2 / Dart 3.13.2:
locked dependency resolution, static analysis (zero errors and warnings; 118
existing informational style notices), optimized web compilation and required
artifact checks all passed. The deployable output is `build/web`.
Two newer transitive package versions remain incompatible with the current
constraints; no overrides were introduced.

Loading failures now offer a reload action and the lightweight profile instead
of leaving only an indefinite spinner. The legacy contact entry point reuses the
real contact page, removing the unfinished form and its unused controllers.
The unused portrait stays on disk but is excluded from the bundle.

Follow-up refinements preserve the same visual style: bubble buttons now show
their expanded state for keyboard focus, animation controllers respect parent
ownership, and route transitions avoid accumulating curve listeners. The 404
page includes a deployment-aware home link. Release arguments are validated
before metadata is rewritten.

No tests, browser automation, Android build or live deployment were performed
for this release preparation. Hosting configuration and a final check on the
actual published URL remain necessary; a passing build does not validate DNS,
HTTPS, server routing or browser interactions.

## Motion, accessibility and SEO

The original slide/wipe style is preserved with overlapping 300ms navigation,
550ms text reveals, steadier menu hover states and a visible current-page state.
Small screens use shorter travel distances; reduced-motion settings remove
route/scroll movement. A native-safe browser media-query bridge also responds
when visitors change their reduced-motion preference while the site is open.
Gallery arrows disable at the boundaries and support
left/right keys while focused. Escape closes the menu and image previews.

Scrolling refinements isolate homepage section/card repaints, stop one-shot
visibility tracking after a reveal starts, remove finished text-reveal layers,
and keep project-card content stable while its rotation animates. The dismissed
menu is offstage. Transition curves no longer create persistent status listeners
on each rebuild. These follow [Flutter performance guidance](https://docs.flutter.dev/perf/best-practices)
without changing the original motion style or adding scrolling packages.
Static analysis remains at zero errors and 123 existing warnings/style notices.
No tests, browser checks or builds were run for this refinement, and a frame-rate
improvement has not been measured.

`web/profile.html` is a public, fast, printable HTML version containing every
section and verified project link. It works without JavaScript, shares the
portfolio's cream/sage identity, and is linked from the loader and Flutter
footer. Its content, ProfilePage/Person structured data, and runtime route
metadata are generated from `PortfolioData` / `PortfolioMetadata`:

```sh
dart run tool/build_web_release.dart
```

The release script runs the generator before building. Edit the source data
instead of hand-editing `web/profile.html`, `web/portfolio-metadata.js`,
`web/robots.txt` or the marked metadata block in `web/index.html`.

Set `url` in `tool/site.json` to your **real HTTPS public URL**, ending with `/`
(include the subdirectory, if any). The current value is the GitHub Pages URL.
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

The download uses `pdf/Nabin_Shrestha_Resume.pdf`, a copy with the embedded email
link corrected to match the visible address. `pdf/Resume.pdf` remains untouched.
The existing NS identity is also used for web install and Apple touch icons.
To regenerate these assets on macOS after updating the supplied resume:

```sh
swift tool/prepare_portfolio_assets.swift
```

The preparation script refuses an unrecognized email link; review it if the
resume's contact details change. Regenerate web metadata after content changes.

## Historical validation

These results predate the release preparation below.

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

The initial dependency update used releases resolvable with the then-installed
Flutter 3.41.4 / Dart 3.11.1 SDK, including major updates to BLoC,
GetIt, Font Awesome, animate_do and flutter_lints. Font Awesome social buttons
use the new `FaIconData` / `FaIcon` API. Flutter's native-safe
`flutter_web_plugins/url_strategy.dart` replaces the discontinued `url_strategy`.

At that point, `animations` remained at 2.2.0 and `url_launcher_android` at 6.3.30 because
their [newer](https://pub.dev/packages/animations/changelog)
[releases](https://pub.dev/packages/url_launcher_android/changelog) require
Flutter 3.44 / Dart 3.12. Seven other transitive packages remain SDK-pinned.
No dependency overrides or shared Flutter SDK changes were made.

The environment has since moved to Flutter 3.47.2 / Dart 3.13.2, and the project
already uses `animations` 3.x. Declared SDK minimums now match that dependency:
Flutter 3.44 / Dart 3.12. No further package upgrades were needed for release.

Dependency resolution succeeds and static analysis has no errors; 123 existing
warnings/style notices remain. No tests, browser checks or builds were run for
this dependency-only update. The successful builds documented above predate it.

## Content still needed

The walkthrough/branding update was checked with repository-wide Dart static
analysis: no errors, with the same 123 existing warnings/style notices. No tests,
browser checks or builds were run for this update. Current runtime behaviour
has not been revalidated by the earlier successful builds.

- Verified project screenshots and any remaining repository/store links. Nine
  user-supplied destinations are connected across cards and detail pages; 1Sys,
  and the GIS academic project remain unchanged without links.
  The seven linked Play Store apps now use locally bundled official listing
  images. Neutral artwork is retained for other projects; no images are guessed.
  See [image sources](assets/images/store/SOURCES.md).
- Confirm technologies for projects without explicit resume evidence.
- Personal contributions, engineering challenges and supported outcomes for the
  featured projects. See [the contribution worksheet](docs/project_contributions.md).
- Update the education end date when applicable; it currently follows the resume.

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
- Keep the corrected download copy in sync when replacing the original resume.
- On your final hosting domain, check direct project links, resume download,
  email actions, mobile navigation, and the configured SPA fallback.
