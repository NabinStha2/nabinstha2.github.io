import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:my_portfolio/app/configs/colors.dart';

import 'portfolio_data.dart';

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
      url: PortfolioData.profile.githubUrl,
    ),
    SocialData(
      name: 'LinkedIn',
      iconData: FontAwesomeIcons.linkedin,
      url: PortfolioData.profile.linkedInUrl,
    ),
  ];

  static final mobileTechnologies = PortfolioData.skillGroups.first.skills;
  static final otherTechnologies = PortfolioData.skillGroups
      .skip(1)
      .expand((group) => group.skills)
      .toList();

  static final experienceData = PortfolioData.experiences
      .map(
        (experience) => ExperienceData(
          company: experience.company,
          position: experience.role,
          duration: experience.period,
          location: '',
          roles: experience.responsibilities,
        ),
      )
      .toList();

  static const _categories = {
    'Mero Padhai': 'Education',
    '1Sys': 'Laundry management',
    'Enirman': 'Home building',
    'Krishi Connect': 'Agriculture and community',
    'Rojgar': 'Job marketplace',
    'Nepal EDU': 'Education',
    'Moments': 'Social networking',
    'GIS-Based Land Registration System': 'Academic project',
    'Everest Gateway': 'Travel and tourism',
    'Bhumi Sewa': 'Sustainability',
    'Enirman Engineer': 'Construction management',
  };

  // The original project widgets consume ProjectItemData. Adapt the resume
  // source here rather than maintaining a second set of portfolio content.
  static final projects = PortfolioData.projects
      .map(
        (project) => ProjectItemData(
          title: project.name,
          subtitle: project.description,
          portfolioDescription: project.description,
          features: project.features,
          engineeringNotes: project.engineeringNotes,
          caseStudy: project.caseStudy,
          screenshotCaptions: project.screenshotCaptions,
          verifiedTechnologies: project.verifiedTechnologies,
          primaryColor: AppColors.kSecondary,
          category: _categories[project.name] ?? '',
          platform: project.name == 'Mero Padhai'
              ? 'iOS / Android'
              : project.name == 'Rojgar'
              ? 'Web'
              : project.playStoreUrl != null
              ? 'Android'
              : '',
          technologyUsed: project.verifiedTechnologies.isEmpty
              ? null
              : project.verifiedTechnologies.join(' · '),
          projectAssets: project.screenshots,
          // Neutral artwork is retained for projects without verified imagery.
          image: 'assets/images/circle.png',
          coverUrl: 'assets/images/circle.png',
          playStoreUrl: project.playStoreUrl ?? '',
          isOnPlayStore: project.playStoreUrl != null,
          gitHubUrl: project.githubUrl ?? '',
          isPublic: project.githubUrl != null,
          hasBeenReleased: project.playStoreUrl != null,
        ),
      )
      .toList();

  static final recentWorks = projects;
  static final featuredProjects = PortfolioData.featuredProjectNames
      .map((name) => projects.firstWhere((project) => project.title == name))
      .toList(growable: false);
}
