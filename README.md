# Nabin Shrestha — Portfolio

Flutter portfolio preserving the original sage/cream palette, animated text
reveals, full-screen navigation, page transitions, project gallery, and footer.
Professional content comes from `pdf/Resume.pdf`.

The home page leads with software engineering across Flutter, native Android,
and Java backend development. It includes selected work and a concise employment
summary. Desktop navigation provides direct access to work, experience, contact,
and the resume; the original animated full-screen menu remains available.

The project gallery supports filters and a direct project selector. Detail pages
include product features, verified implementation notes where available,
official store imagery, source/store links, and project-sharing/contact actions.

## Run in a browser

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
flutter build web
```

Serve `build/web` using a static web host. Configure unknown paths to serve
`index.html` so refreshes and direct project links work. For subdirectory hosting,
build with `--base-href /your-subdirectory/`. If the local icon-subsetting process
is killed, try `flutter build web --no-tree-shake-icons` (larger icon fonts).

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

## Content still needed

Previous validation: the web release and five widget tests passed. No tests
were added or run for the subsequent project-link update, as requested.
Repository-wide analysis reports 124
legacy warnings/style notices and no errors. Android debug validation stops
before app compilation because Gradle 7.6.3 cannot run with the installed Java
25 (`Unsupported class file major version 69`); align the Android Java/Gradle
toolchain before retrying that build.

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
