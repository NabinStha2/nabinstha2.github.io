import 'package:flutter/material.dart';
import '../../app/configs/colors.dart';
import '../../app/configs/data.dart';
import '../../widgets/animated_text_slide_box_transition.dart';
import '../../widgets/scroll_reveal.dart';
import 'widgets/animated_background_circle.dart';
import 'widgets/animated_project_card.dart';
import 'widgets/project_scroll_icons.dart';

class ProjectListPage extends StatefulWidget {
  const ProjectListPage({super.key});

  @override
  State<ProjectListPage> createState() => _ProjectListPageState();
}

class _ProjectListPageState extends State<ProjectListPage> {
  final _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final mobile = width < 768;
        final cardWidth = mobile
            ? (width - 64).clamp(0.0, 440.0)
            : width < 1100
                ? 360.0
                : 380.0;
        final scale = MediaQuery.textScalerOf(context).scale(1);
        final cardHeight = 450.0 * scale.clamp(1, 2.5) + 208;
        final sectionHeight = cardHeight + 260;
        return ScrollReveal(
          builder: (context, controller) => SizedBox(
            height: sectionHeight,
            child: ClipRect(
              child: Stack(
                children: [
                  Positioned.fill(
                    child: Center(
                      child: AnimatedBackgroundCircle(
                        animation: controller,
                        targetWidth: width,
                        targetHeight: sectionHeight,
                      ),
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding:
                            EdgeInsets.fromLTRB(mobile ? 24 : 56, 48, 24, 20),
                        child: AnimatedTextSlideBoxTransition(
                          controller: controller,
                          text: 'Projects from my journey',
                          coverColor: AppColors.kSecondary,
                          textStyle: const TextStyle(
                            fontSize: 20,
                            height: 1.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      Expanded(
                        child: SlideTransition(
                          position: controller.drive(
                            Tween(begin: const Offset(0.7, 0), end: Offset.zero)
                                .chain(CurveTween(curve: Curves.easeOutCubic)),
                          ),
                          child: ListView.builder(
                            controller: _scrollController,
                            scrollDirection: Axis.horizontal,
                            padding: EdgeInsets.symmetric(
                              horizontal: mobile ? 24 : 56,
                              vertical: 30,
                            ),
                            itemCount: Data.projects.length,
                            itemBuilder: (context, index) => Padding(
                              padding: const EdgeInsets.only(right: 24),
                              child: AnimatedProjectCard(
                                animation: controller,
                                startAngle: index.isEven ? 7 : -7,
                                endAngle: 0,
                                bgColor: AppColors.kDeepBlack,
                                project: Data.projects[index],
                                index: index + 1,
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
          ),
        );
      },
    );
  }
}
