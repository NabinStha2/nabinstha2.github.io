enum PortfolioSection {
  home('Home'),
  about('About'),
  experience('Experience'),
  skills('Skills'),
  projects('Projects'),
  education('Education'),
  contact('Contact');

  const PortfolioSection(this.label);

  final String label;
}

class PortfolioProfile {
  const PortfolioProfile({
    required this.name,
    required this.role,
    required this.location,
    required this.email,
    required this.phone,
    required this.linkedInUrl,
    required this.githubUrl,
    required this.introduction,
    required this.about,
  });

  final String name;
  final String role;
  final String location;
  final String email;
  final String phone;
  final String linkedInUrl;
  final String githubUrl;
  final String introduction;
  final String about;
}

class PortfolioExperience {
  const PortfolioExperience({
    required this.role,
    required this.company,
    required this.period,
    required this.responsibilities,
  });

  final String role;
  final String company;
  final String period;
  final List<String> responsibilities;
}

class PortfolioSkillGroup {
  const PortfolioSkillGroup({
    required this.name,
    required this.skills,
  });

  final String name;
  final List<String> skills;
}

class PortfolioEducation {
  const PortfolioEducation({
    required this.degree,
    required this.institution,
    required this.period,
    this.major,
  });

  final String degree;
  final String institution;
  final String period;
  final String? major;
}

class PortfolioProject {
  const PortfolioProject({
    required this.name,
    required this.description,
    this.features = const [],
    this.verifiedTechnologies = const [],
    this.playStoreUrl,
    this.githubUrl,
    this.screenshots = const [],
    this.engineeringNotes = const [],
  });

  final String name;
  final String description;
  final List<String> features;
  final List<String> verifiedTechnologies;
  final String? playStoreUrl;
  final String? githubUrl;
  final List<String> screenshots;
  final List<String> engineeringNotes;
}
