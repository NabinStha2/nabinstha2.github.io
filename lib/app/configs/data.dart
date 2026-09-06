import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:my_portfolio/app/configs/colors.dart';
import 'package:my_portfolio/screens/home/socials.dart';
import 'package:my_portfolio/widgets/project_item.dart';

/// Compatibility models used by the original animated project and experience
/// screens. New portfolio content is centralised in [PortfolioData].
class CertificationData {
  CertificationData({
    required this.title,
    required this.image,
    required this.imageSize,
    required this.url,
    required this.awardedBy,
  });

  final String image;
  final double imageSize;
  final String url;
  final String title;
  final String awardedBy;
}

class NoteWorthyProjectDetails {
  NoteWorthyProjectDetails({
    required this.projectName,
    required this.isOnPlayStore,
    required this.isPublic,
    required this.technologyUsed,
    required this.isWeb,
    required this.isLive,
    this.projectDescription,
    this.playStoreUrl,
    this.webUrl,
    this.hasBeenReleased,
    this.gitHubUrl,
  });

  final String projectName;
  final bool isPublic;
  final bool isOnPlayStore;
  final bool isWeb;
  final String? projectDescription;
  final bool isLive;
  final bool? hasBeenReleased;
  final String? playStoreUrl;
  final String? gitHubUrl;
  final String? webUrl;
  final String? technologyUsed;
}

class ExperienceData {
  ExperienceData({
    required this.position,
    required this.roles,
    required this.location,
    required this.duration,
    required this.company,
    this.companyUrl,
  });

  final String company;
  final String? companyUrl;
  final String location;
  final String duration;
  final String position;
  final List<String> roles;
}

class SkillData {
  SkillData({required this.skillName, required this.skillLevel});

  final String skillName;
  final double skillLevel;
}

class SubMenuData {
  SubMenuData({
    required this.title,
    this.isSelected,
    this.content,
    this.skillData,
    this.isAnimation = false,
  });

  final String title;
  final String? content;
  final List<SkillData>? skillData;
  bool isAnimation;
  bool? isSelected;
}

abstract final class Data {
  static final socialData = <SocialData>[
    SocialData(
      name: 'GitHub',
      iconData: FontAwesomeIcons.github,
      url: 'https://github.com/NabinStha2',
    ),
    SocialData(
      name: 'LinkedIn',
      iconData: FontAwesomeIcons.linkedin,
      url: 'https://linkedin.com/in/nabin-shrestha-80016022a',
    ),
  ];

  static const mobileTechnologies = <String>[
    'Flutter',
    'Dart',
    'Kotlin',
    'Android',
  ];

  static const otherTechnologies = <String>[
    'Java',
    'Spring Boot',
    'JDBC',
    'Node.js',
    'Firebase',
    'REST APIs',
    'MySQL',
    'MongoDB',
    'Git',
    'GitHub',
    'Python',
  ];

  static final experienceData = <ExperienceData>[
    ExperienceData(
      company: 'MeroPadhai / Clinch Tech',
      position: 'Senior Flutter Developer',
      duration: 'Apr 2022 – Aug 2024',
      location: 'Location not specified',
      roles: const [
        'Built and deployed Flutter applications for iOS and Android, including payment integration.',
        'Integrated REST APIs, push notifications, and real-time updates.',
        'Implemented complex functionality with BLoC architecture and native Java/Kotlin knowledge.',
      ],
    ),
    ExperienceData(
      company: 'Envision Nepal',
      position: 'Flutter Developer — Freelancing',
      duration: 'Oct 2022 – Dec 2023',
      location: 'Location not specified',
      roles: const [
        'Implemented user interfaces and reusable custom Flutter widgets.',
        'Contributed to code reviews, debugging, and performance optimisation.',
      ],
    ),
    ExperienceData(
      company: 'Black Tech',
      position: 'Flutter Developer Intern',
      duration: 'Jan 2022 – Mar 2022',
      location: 'Location not specified',
      roles: const [
        'Developed Flutter applications in a team alongside senior engineers.',
        'Implemented interfaces, animations, and responsive layouts.',
      ],
    ),
  ];

  static final recentWorks = <ProjectItemData>[
    _project(
      title: 'Mero Padhai',
      category: 'Education',
      platform: 'iOS / Android',
      description:
          'An online schooling application providing educational services to students in Nepal.',
      technology: 'Flutter',
    ),
    _project(
      title: '1Sys',
      category: 'Laundry management',
      description:
          'A platform for finding laundries, comparing services and prices, placing orders, tracking progress, and receiving delivery.',
    ),
    _project(
      title: 'Enirman',
      category: 'Home building',
      description:
          'A software application designed to simplify the home-building process.',
    ),
    _project(
      title: 'Krishi Connect',
      category: 'Agriculture and community',
      description:
          'A location-focused solution supporting farmers, companies, and communities.',
      technology: 'Google Maps',
    ),
    _project(
      title: 'Rojgar',
      category: 'Job marketplace',
      platform: 'Web',
      description:
          'A web-based job marketplace with posting, bidding, collaboration, payments, ratings, reviews, and profiles.',
    ),
    _project(
      title: 'Nepal EDU',
      category: 'Education',
      description:
          'An online learning platform providing educational videos and textbooks.',
    ),
    _project(
      title: 'Moments',
      category: 'Social networking',
      description:
          'A social networking application with photo sharing, posts, comments, likes, and real-time chat.',
      technology: 'Socket.IO',
    ),
    _project(
      title: 'GIS-Based Land Registration System',
      category: 'Academic project',
      description:
          'A land registration project involving mapping, polygon and geospatial functionality, area representation, and land transfer.',
    ),
    _project(
      title: 'Everest Gateway',
      category: 'Travel and tourism',
      description:
          'Travel software for Everest-region treks, tours, and itineraries.',
    ),
  ];

  static final projects = recentWorks;

  static ProjectItemData _project({
    required String title,
    required String category,
    required String description,
    String platform = 'Platform not specified',
    String? technology,
  }) {
    return ProjectItemData(
      title: title,
      subtitle: description,
      platform: platform,
      primaryColor: AppColors.kSecondary,
      image: 'assets/images/circle.png',
      coverUrl: 'assets/images/circle.png',
      portfolioDescription: description,
      category: category,
      technologyUsed: technology,
    );
  }
}
