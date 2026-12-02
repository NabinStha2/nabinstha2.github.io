import 'package:material_ui/material_ui.dart';

import '../../widgets/project_links.dart';
import '../../widgets/project_screenshots.dart';
import '../../app/configs/colors.dart';
import '../../app/configs/motion.dart';
import '../../app/configs/data.dart';
import '../../app/route/routes.dart';
import '../../widgets/animated_bubble_button.dart';
import '../../widgets/animated_text_slide_box_transition.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/project_item.dart';
import '../../widgets/scroll_reveal.dart';

class ProjectsShowcase extends StatelessWidget {
  const ProjectsShowcase({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return Padding(
      padding: const EdgeInsets.only(top: 72, bottom: 64),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: width < 768 ? 24 : width * 0.1,
            ),
            child: ScrollReveal(
              builder: (context, controller) => Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AnimatedTextSlideBoxTransition(
                    controller: controller,
                    text: 'Selected work',
                    coverColor: AppColors.kPrimary,
                    textStyle: TextStyle(
                      fontFamily: 'CascadiaCode',
                      fontSize: width < 768 ? 28 : 42,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Explore the products, interfaces, and real-time features I have worked on.',
                    style: TextStyle(fontSize: 16, height: 1.7),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 50),
          for (var index = 0; index < Data.featuredProjects.length; index++)
            RepaintBoundary(
              child: _ShowcaseRow(
                project: Data.featuredProjects[index],
                number: index + 1,
              ),
            ),
          const SizedBox(height: 44),
          Center(
            child: CustomButton(
              label: 'View All Projects',
              icon: Icons.arrow_forward,
              onPressed: () => Navigator.pushNamed(context, Routes.projects),
            ),
          ),
        ],
      ),
    );
  }
}

class _ShowcaseRow extends StatefulWidget {
  const _ShowcaseRow({required this.project, required this.number});

  final ProjectItemData project;
  final int number;

  @override
  State<_ShowcaseRow> createState() => _ShowcaseRowState();
}

class _ShowcaseRowState extends State<_ShowcaseRow> {
  bool _hovered = false;

  void _open() => Navigator.pushNamed(
    context,
    Routes.projectDetails,
    arguments: widget.project,
  );

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final wide = width >= 1024;
    final hoverDuration = MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : PortfolioMotion.hover;
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: hoverDuration,
        width: double.infinity,
        color: _hovered
            ? AppColors.kPrimary
            : AppColors.kSecondary.withValues(alpha: 0.35),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: wide ? width * 0.1 : 24,
            vertical: wide ? 54 : 36,
          ),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final heading = Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AnimatedContainer(
                    margin: const EdgeInsets.only(top: 17, right: 12),
                    duration: hoverDuration,
                    width: wide ? (_hovered ? 90 : 65) : 20,
                    height: 1,
                    color: AppColors.grey600,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 7),
                    child: Text(
                      widget.number.toString().padLeft(2, '0'),
                      style: const TextStyle(fontSize: 14),
                    ),
                  ),
                  const SizedBox(width: 24),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.project.title,
                          style: TextStyle(
                            fontFamily: 'CascadiaCode',
                            fontSize: wide ? 34 : 24,
                            height: 1.35,
                          ),
                        ),
                        const SizedBox(height: 14),
                        Text(
                          widget.project.subtitle,
                          style: const TextStyle(
                            fontSize: 15,
                            height: 1.7,
                            color: AppColors.grey700,
                          ),
                        ),
                        const SizedBox(height: 14),
                        Text(
                          widget.project.category.toUpperCase(),
                          style: const TextStyle(
                            color: AppColors.grey700,
                            fontSize: 12,
                            letterSpacing: 1.4,
                            height: 1.7,
                          ),
                        ),
                        if (widget.project.verifiedTechnologies.isNotEmpty) ...[
                          const SizedBox(height: 10),
                          Text(
                            widget.project.verifiedTechnologies.join(' · '),
                            style: const TextStyle(
                              fontSize: 13,
                              height: 1.7,
                              color: AppColors.grey700,
                            ),
                          ),
                        ],
                        if (widget.project.playStoreUrl.isNotEmpty ||
                            widget.project.gitHubUrl.isNotEmpty) ...[
                          const SizedBox(height: 18),
                          ProjectLinks(project: widget.project),
                        ],
                      ],
                    ),
                  ),
                ],
              );
              final preview = widget.project.projectAssets.isNotEmpty
                  ? SizedBox(
                      width: wide ? 260 : constraints.maxWidth,
                      child: Column(
                        children: [
                          ProjectScreenshots(
                            project: widget.project,
                            height: 230,
                          ),
                          const SizedBox(height: 16),
                          TextButton.icon(
                            onPressed: _open,
                            icon: const Icon(Icons.arrow_forward),
                            label: Text(
                              widget.project.caseStudy != null
                                  ? 'Read walkthrough'
                                  : 'View project',
                            ),
                            style: TextButton.styleFrom(
                              foregroundColor: AppColors.kBlack,
                            ),
                          ),
                        ],
                      ),
                    )
                  : SizedBox(
                      width: wide ? 240 : constraints.maxWidth,
                      height: wide ? 170 : 120,
                      child: Stack(
                        alignment: Alignment.centerRight,
                        children: [
                          // Neutral artwork from the original assets; no project
                          // screenshot has been supplied for these projects.
                          AnimatedContainer(
                            duration: hoverDuration,
                            width: _hovered ? 230 : 150,
                            height: 120,
                            color: AppColors.kSecondary,
                          ),
                          Image.asset(
                            'assets/images/circle.png',
                            width: 125,
                            height: 125,
                            excludeFromSemantics: true,
                          ),
                          Align(
                            alignment: Alignment.bottomLeft,
                            child: AnimatedBubbleButton(
                              title: widget.project.caseStudy != null
                                  ? 'READ WALKTHROUGH'
                                  : 'VIEW PROJECT',
                              color: AppColors.grey100,
                              imageColor: AppColors.kBlack,
                              targetWidth: widget.project.caseStudy != null
                                  ? 220
                                  : 190,
                              hovering: _hovered,
                              titleStyle: const TextStyle(
                                color: AppColors.kBlack,
                                fontSize: 13,
                              ),
                              onTap: _open,
                            ),
                          ),
                        ],
                      ),
                    );
              return wide
                  ? Row(
                      children: [
                        Expanded(child: heading),
                        const SizedBox(width: 40),
                        preview,
                      ],
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [heading, const SizedBox(height: 30), preview],
                    );
            },
          ),
        ),
      ),
    );
  }
}
