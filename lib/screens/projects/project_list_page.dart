import 'package:flutter/material.dart';
import '../../app/configs/colors.dart';
import '../../app/configs/motion.dart';
import '../../app/configs/data.dart';
import '../../widgets/animated_text_slide_box_transition.dart';
import '../../widgets/project_item.dart';
import '../../widgets/scroll_reveal.dart';
import 'widgets/animated_background_circle.dart';
import 'widgets/animated_project_card.dart';
import 'widgets/project_scroll_icons.dart';

enum _ProjectFilter {
  all('All work'),
  android('Android apps'),
  source('Source code'),
  other('Other work');

  const _ProjectFilter(this.label);
  final String label;

  bool includes(ProjectItemData project) => switch (this) {
        all => true,
        android => project.playStoreUrl.isNotEmpty,
        source => project.gitHubUrl.isNotEmpty,
        other => project.playStoreUrl.isEmpty && project.gitHubUrl.isEmpty,
      };
}

class ProjectListPage extends StatefulWidget {
  const ProjectListPage({super.key});

  @override
  State<ProjectListPage> createState() => _ProjectListPageState();
}

class _ProjectListPageState extends State<ProjectListPage> {
  final _scrollController = ScrollController();
  _ProjectFilter _filter = _ProjectFilter.all;

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _jumpTo(int index, double stride) {
    if (!_scrollController.hasClients) return;
    final target =
        (index * stride).clamp(0.0, _scrollController.position.maxScrollExtent);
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
    final projects =
        Data.projects.where(_filter.includes).toList(growable: false);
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
        final hasImages =
            projects.any((project) => project.projectAssets.isNotEmpty);
        final cardHeight = 450.0 * scale.clamp(1, 3) + (hasImages ? 208 : 0);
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
                          horizontalPadding, 40, horizontalPadding, 0),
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
                                fontWeight: FontWeight.w600),
                          ),
                          const SizedBox(height: 10),
                          const Text(
                              'Browse published apps and source code, or jump directly to a project.',
                              style: TextStyle(fontSize: 14, height: 1.7)),
                          const SizedBox(height: 24),
                          Wrap(
                            spacing: 10,
                            runSpacing: 10,
                            children: [
                              for (final filter in _ProjectFilter.values)
                                ChoiceChip(
                                  label: Text(
                                      '${filter.label} (${Data.projects.where(filter.includes).length})'),
                                  selected: _filter == filter,
                                  selectedColor: AppColors.kPrimary,
                                  onSelected: (selected) {
                                    if (!selected) return;
                                    if (_scrollController.hasClients) {
                                      _scrollController.jumpTo(0);
                                    }
                                    setState(() => _filter = filter);
                                  },
                                ),
                            ],
                          ),
                          const SizedBox(height: 18),
                          ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 440),
                            child: DropdownButton<int>(
                              style: const TextStyle(
                                  fontFamily: 'CascadiaCode',
                                  fontSize: 14,
                                  color: AppColors.kBlack),
                              isExpanded: true,
                              hint: const Text('Jump to a project'),
                              dropdownColor: AppColors.kPrimary,
                              items: [
                                for (var index = 0;
                                    index < projects.length;
                                    index++)
                                  DropdownMenuItem(
                                    value: index,
                                    child: Text(projects[index].title,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis),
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
                    SizedBox(
                      height: cardHeight + 60,
                      child: SlideTransition(
                        position: MediaQuery.disableAnimationsOf(context)
                            ? const AlwaysStoppedAnimation(Offset.zero)
                            : controller.drive(Tween(
                                    begin: Offset(mobile ? 0.08 : 0.3, 0),
                                    end: Offset.zero)
                                .chain(CurveTween(curve: Curves.easeOutCubic))),
                        child: ListView.builder(
                          controller: _scrollController,
                          scrollDirection: Axis.horizontal,
                          padding: EdgeInsets.symmetric(
                              horizontal: horizontalPadding, vertical: 30),
                          itemCount: projects.length,
                          itemBuilder: (context, index) => Padding(
                            padding: const EdgeInsets.only(right: 24),
                            child: AnimatedProjectCard(
                              key: ValueKey(projects[index].title),
                              animation: controller,
                              startAngle: (index.isEven ? 1 : -1) *
                                  (mobile ? 2.0 : 7.0),
                              endAngle: 0,
                              bgColor: AppColors.kDeepBlack,
                              project: projects[index],
                              index: Data.projects.indexOf(projects[index]) + 1,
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
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
