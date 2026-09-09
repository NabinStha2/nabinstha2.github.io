import 'portfolio_data.dart';

/// Shared by Flutter page titles and the static web metadata generator.
abstract final class PortfolioMetadata {
  static const title = 'Nabin Shrestha — Software Engineer | Mobile & Backend';
  static const description =
      'Sydney-based software engineer working with Flutter, native Android, Kotlin, Jetpack Compose, Java and Spring Boot. Explore projects, experience and resume.';

  static final pages = <String, ({String title, String description})>{
    '/': (title: title, description: description),
    '/about': (
      title: 'About — Nabin Shrestha',
      description: PortfolioData.profile.about,
    ),
    '/experience': (
      title: 'Experience — Nabin Shrestha',
      description:
          'Professional Flutter development experience at MeroPadhai / Clinch Tech, Envision Nepal and Black Tech. iOS, Android, REST APIs, payments and BLoC.',
    ),
    '/skills': (
      title: 'Skills — Nabin Shrestha',
      description:
          'Mobile and backend development skills: Flutter, Dart, Kotlin, Jetpack Compose, Java, Spring Boot, Firebase, REST APIs, MySQL and MongoDB.',
    ),
    '/projects': (
      title: 'Projects — Nabin Shrestha',
      description:
          'Explore published applications and source code, including Mero Padhai, Enirman, Moments and Rojgar, with official store previews and verified links.',
    ),
    '/education': (
      title: 'Education — Nabin Shrestha',
      description:
          'Computer engineering at Tribhuvan University and postgraduate information technology study, majoring in cybersecurity, at Asia Pacific International College.',
    ),
    '/contact': (
      title: 'Contact — Nabin Shrestha',
      description:
          'Contact Nabin Shrestha, a Sydney-based software engineer working across Flutter, native Android and Java backend development.',
    ),
    for (final project in PortfolioData.projects)
      '/project_details/${project.name}': (
        title: '${project.name} — Nabin Shrestha',
        description: project.description,
      ),
  };

  static String pageTitle(String? route) {
    final uri = Uri.tryParse(route ?? '/');
    final path = uri == null ? '' : '/${uri.pathSegments.join('/')}';
    return pages[path]?.title ?? 'Page not found — Nabin Shrestha';
  }
}
