import '../../widgets/project_item.dart';

enum ProjectSource {
  all('All work'),
  android('Android apps'),
  source('Source code'),
  other('Other work');

  const ProjectSource(this.label);
  final String label;

  bool includes(ProjectItemData project) => switch (this) {
    all => true,
    android => project.playStoreUrl.isNotEmpty,
    source => project.gitHubUrl.isNotEmpty,
    other => project.playStoreUrl.isEmpty && project.gitHubUrl.isEmpty,
  };
}

enum ProjectPresentation { gallery, grid }

/// Searches existing evidence only. A general profile skill does not imply
/// that a particular project used that technology.
class ProjectQuery {
  const ProjectQuery({
    this.text = '',
    this.source = ProjectSource.all,
    this.technology,
  });

  final String text;
  final ProjectSource source;
  final String? technology;

  bool get isActive =>
      text.trim().isNotEmpty ||
      source != ProjectSource.all ||
      technology != null;

  bool matches(ProjectItemData project, {bool includeSource = true}) {
    if (includeSource && !source.includes(project)) return false;
    if (technology != null &&
        !project.verifiedTechnologies.contains(technology)) {
      return false;
    }
    final terms = text.toLowerCase().trim().split(RegExp(r'\s+'));
    final searchableText = [
      project.title,
      project.category,
      project.platform,
      project.portfolioDescription,
      ...project.verifiedTechnologies,
      ...project.features,
      ...project.engineeringNotes,
    ].join(' ').toLowerCase();
    return terms.every(searchableText.contains);
  }
}
