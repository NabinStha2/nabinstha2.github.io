import 'package:material_ui/material_ui.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

import '../../app/configs/colors.dart';
import '../../app/configs/motion.dart';
import '../../app/configs/data.dart';
import '../../widgets/animated_text_slide_box_transition.dart';
import '../../widgets/project_item.dart';
import '../../widgets/scroll_reveal.dart';
import 'widgets/animated_background_circle.dart';
import 'widgets/animated_project_card.dart';
import 'widgets/project_scroll_icons.dart';
import 'widgets/project_browser_controls.dart';
import 'project_filters.dart';

class ProjectListPage extends StatefulWidget {
  const ProjectListPage({super.key});

  @override
  State<ProjectListPage> createState() => _ProjectListPageState();
}

class _ProjectListPageState extends State<ProjectListPage> {
  final _scrollController = ScrollController();
  final _searchController = TextEditingController();
  ProjectSource _source = ProjectSource.all;
  String? _technology;
  ProjectPresentation _presentation = ProjectPresentation.gallery;

  void _update(VoidCallback change) {
    if (_scrollController.hasClients) _scrollController.jumpTo(0);
    setState(change);
  }

  void _reset() => _update(() {
    _searchController.clear();
    _source = ProjectSource.all;
    _technology = null;
  });

  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _jumpTo(int index, double stride) {
    if (!_scrollController.hasClients) return;
    final target = (index * stride).clamp(
      0.0,
      _scrollController.position.maxScrollExtent,
    );
    if (MediaQuery.disableAnimationsOf(context)) {
      _scrollController.jumpTo(target);
      return;
    }
    _scrollController.animateTo(
      target,
      duration: PortfolioMotion.navigation,
      curve: Curves.easeInOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final query = ProjectQuery(
      text: _searchController.text,
      source: _source,
      technology: _technology,
    );
    final projects = Data.projects.where(query.matches).toList(growable: false);
    final technologies =
        Data.projects
            .expand((project) => project.verifiedTechnologies)
            .toSet()
            .toList()
          ..sort();
    final sourceCounts = {
      for (final source in ProjectSource.values)
        source: Data.projects
            .where(
              (project) =>
                  source.includes(project) &&
                  query.matches(project, includeSource: false),
            )
            .length,
    };
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final mobile = width < 768;
        final horizontalPadding = mobile ? 24.0 : 56.0;
        final cardWidth = mobile
            ? (width - 64).clamp(0.0, 440.0)
            : width < 1100
            ? 360.0
            : 380.0;
        final scale = MediaQuery.textScalerOf(context).scale(1);
        final hasImages = projects.any(
          (project) => project.projectAssets.isNotEmpty,
        );
        final cardHeight = 560.0 * scale.clamp(1, 3) + (hasImages ? 208 : 0);
        return ScrollReveal(
          builder: (context, controller) => ClipRect(
            child: Stack(
              children: [
                Positioned.fill(
                  child: LayoutBuilder(
                    builder: (context, box) => AnimatedBackgroundCircle(
                      animation: controller,
                      targetWidth: box.maxWidth,
                      targetHeight: box.maxHeight,
                    ),
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.fromLTRB(
                        horizontalPadding,
                        40,
                        horizontalPadding,
                        0,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AnimatedTextSlideBoxTransition(
                            controller: controller,
                            text: 'Explore the work',
                            coverColor: AppColors.kSecondary,
                            textStyle: const TextStyle(
                              fontSize: 24,
                              height: 1.5,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 10),
                          const Text(
                            'Find relevant work by feature or verified technology. Keep the animated gallery, or switch to a grid for an overview.',
                            style: TextStyle(fontSize: 14, height: 1.7),
                          ),
                          const SizedBox(height: 24),
                          ProjectBrowserControls(
                            searchController: _searchController,
                            query: query,
                            technologies: technologies,
                            sourceCounts: sourceCounts,
                            presentation: _presentation,
                            resultCount: projects.length,
                            totalCount: Data.projects.length,
                            onSearchChanged: (_) => _update(() {}),
                            onSourceChanged: (source) =>
                                _update(() => _source = source),
                            onTechnologyChanged: (technology) =>
                                _update(() => _technology = technology),
                            onPresentationChanged: (presentation) =>
                                _update(() => _presentation = presentation),
                            onReset: _reset,
                          ),
                          const SizedBox(height: 18),
                          if (_presentation == ProjectPresentation.gallery &&
                              projects.isNotEmpty)
                            ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: 440),
                              child: DropdownButton<int>(
                                style: const TextStyle(
                                  fontFamily: 'CascadiaCode',
                                  fontSize: 14,
                                  color: AppColors.kBlack,
                                ),
                                isExpanded: true,
                                hint: const Text('Jump to a project'),
                                dropdownColor: AppColors.kPrimary,
                                items: [
                                  for (
                                    var index = 0;
                                    index < projects.length;
                                    index++
                                  )
                                    DropdownMenuItem(
                                      value: index,
                                      child: Text(
                                        projects[index].title,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                ],
                                onChanged: (index) {
                                  if (index != null) {
                                    _jumpTo(index, cardWidth + 24);
                                  }
                                },
                              ),
                            ),
                        ],
                      ),
                    ),
                    if (projects.isEmpty)
                      _emptyResults()
                    else if (_presentation == ProjectPresentation.grid)
                      _projectGrid(projects, width, horizontalPadding, scale)
                    else ...[
                      SizedBox(
                        height: cardHeight + 60,
                        child: SlideTransition(
                          position: MediaQuery.disableAnimationsOf(context)
                              ? const AlwaysStoppedAnimation(Offset.zero)
                              : controller.drive(
                                  Tween(
                                    begin: Offset(mobile ? 0.08 : 0.3, 0),
                                    end: Offset.zero,
                                  ).chain(
                                    CurveTween(curve: Curves.easeOutCubic),
                                  ),
                                ),
                          child: ListView.builder(
                            controller: _scrollController,
                            scrollDirection: Axis.horizontal,
                            padding: EdgeInsets.symmetric(
                              horizontal: horizontalPadding,
                              vertical: 30,
                            ),
                            itemCount: projects.length,
                            itemBuilder: (context, index) => Padding(
                              padding: const EdgeInsets.only(right: 24),
                              child: AnimatedProjectCard(
                                key: ValueKey(projects[index].title),
                                animation: controller,
                                startAngle:
                                    (index.isEven ? 1 : -1) *
                                    (mobile ? 2.0 : 7.0),
                                endAngle: 0,
                                bgColor: AppColors.kDeepBlack,
                                project: projects[index],
                                index:
                                    Data.projects.indexOf(projects[index]) + 1,
                                width: cardWidth,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Align(
                        alignment: Alignment.centerRight,
                        child: ProjectScrollIcons(
                          scrollController: _scrollController,
                          cardWidth: cardWidth + 24,
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _emptyResults() => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 56),
    child: Center(
      child: Column(
        children: [
          const Icon(Icons.search_off, size: 36, color: AppColors.kBlack),
          const SizedBox(height: 16),
          const Text(
            'No matching projects',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 10),
          const Text(
            'Try a different feature or technology, or reset your filters to see all work.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 14, height: 1.7),
          ),
          const SizedBox(height: 20),
          OutlinedButton.icon(
            onPressed: _reset,
            style: OutlinedButton.styleFrom(foregroundColor: AppColors.kBlack),
            icon: const Icon(Icons.restart_alt),
            label: const Text('Show all projects'),
          ),
        ],
      ),
    ),
  );

  Widget _projectGrid(
    List<ProjectItemData> projects,
    double width,
    double horizontalPadding,
    double textScale,
  ) {
    final availableWidth = width - horizontalPadding * 2;
    // Wider cards at large text sizes prevent cramped multi-column layouts.
    final minCardWidth = 320 * textScale.clamp(1.0, 2.0);
    final columns = ((availableWidth + 24) / (minCardWidth + 24))
        .floor()
        .clamp(1, 3)
        .toInt();
    return Padding(
      padding: EdgeInsets.fromLTRB(
        horizontalPadding,
        24,
        horizontalPadding,
        40,
      ),
      child: MasonryGridView.count(
        primary: false,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.zero,
        crossAxisCount: columns,
        crossAxisSpacing: 24,
        mainAxisSpacing: 24,
        itemCount: projects.length,
        itemBuilder: (context, index) => AnimatedProjectCard(
          key: ValueKey(projects[index].title),
          animation: const AlwaysStoppedAnimation(1.0),
          startAngle: 0,
          bgColor: AppColors.kDeepBlack,
          project: projects[index],
          index: Data.projects.indexOf(projects[index]) + 1,
          width: double.infinity,
          naturalHeight: true,
        ),
      ),
    );
  }
}
