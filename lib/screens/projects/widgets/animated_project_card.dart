import 'package:material_ui/material_ui.dart';

import '../../../app/configs/colors.dart';
import '../../../app/route/routes.dart';
import '../../../widgets/project_item.dart';
import '../../../widgets/project_links.dart';
import '../../../widgets/project_screenshots.dart';

class AnimatedProjectCard extends StatelessWidget {
  const AnimatedProjectCard({
    super.key,
    required this.animation,
    this.startAngle = 7,
    this.endAngle = 0,
    required this.bgColor,
    required this.project,
    this.index = 0,
    this.width = 360,
    this.naturalHeight = false,
  });

  final Animation<double> animation;
  final double startAngle;
  final double endAngle;
  final Color bgColor;
  final int index;
  final double width;
  final ProjectItemData project;
  final bool naturalHeight;

  @override
  Widget build(BuildContext context) {
    final description = Text(
      project.portfolioDescription,
      maxLines: naturalHeight ? null : 8,
      overflow: naturalHeight ? TextOverflow.visible : TextOverflow.ellipsis,
      style: const TextStyle(
        color: AppColors.kWhite,
        fontSize: 14,
        height: 1.7,
        fontWeight: FontWeight.w400,
      ),
    );
    return RotationTransition(
      turns: MediaQuery.disableAnimationsOf(context)
          ? AlwaysStoppedAnimation(endAngle / 360)
          : animation.drive(
              Tween(
                begin: startAngle / 360,
                end: endAngle / 360,
              ).chain(CurveTween(curve: Curves.easeOutCubic)),
            ),
      // Rotation repaints the transform, not the card's text and screenshots.
      child: RepaintBoundary(
        child: SizedBox(
          width: width,
          child: Material(
            color: bgColor,
            borderRadius: BorderRadius.circular(20),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              mouseCursor: SystemMouseCursors.click,
              hoverColor: AppColors.kWhite.withValues(alpha: 0.08),
              onTap: () => Navigator.pushNamed(
                context,
                Routes.projectDetails,
                arguments: project,
              ),
              child: Padding(
                padding: const EdgeInsets.all(26),
                child: Stack(
                  children: [
                    Positioned(
                      bottom: 15,
                      right: -30,
                      child: Image.asset(
                        'assets/images/circle.png',
                        height: 140,
                        width: 140,
                        color: AppColors.kSecondary.withValues(alpha: 0.2),
                        excludeFromSemantics: true,
                      ),
                    ),
                    Column(
                      mainAxisSize: naturalHeight
                          ? MainAxisSize.min
                          : MainAxisSize.max,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '/ ${index.toString().padLeft(2, '0')}',
                          style: const TextStyle(
                            color: AppColors.kSecondary,
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(height: 22),
                        Text(
                          project.title,
                          style: const TextStyle(
                            color: AppColors.kWhite,
                            fontSize: 22,
                            height: 1.35,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 18),
                        Text(
                          [
                            project.category,
                            project.platform,
                          ].where((value) => value.isNotEmpty).join(' · '),
                          style: const TextStyle(
                            color: AppColors.kSecondary,
                            fontSize: 12,
                            height: 1.6,
                          ),
                        ),
                        const SizedBox(height: 18),
                        if (project.projectAssets.isNotEmpty) ...[
                          ProjectScreenshots(project: project, height: 190),
                          const SizedBox(height: 18),
                        ],
                        if (naturalHeight)
                          description
                        else
                          Expanded(child: description),
                        if (project.verifiedTechnologies.isNotEmpty) ...[
                          const SizedBox(height: 18),
                          Text(
                            project.verifiedTechnologies.join(' · '),
                            maxLines: naturalHeight ? null : 3,
                            overflow: naturalHeight
                                ? TextOverflow.visible
                                : TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: AppColors.kSecondary,
                              fontSize: 12,
                              height: 1.6,
                            ),
                          ),
                        ],
                        const SizedBox(height: 20),
                        ProjectLinks(project: project, onDark: true),
                        if (project.playStoreUrl.isNotEmpty ||
                            project.gitHubUrl.isNotEmpty)
                          const SizedBox(height: 12),
                        const Row(
                          children: [
                            Expanded(
                              child: Text(
                                'View project',
                                style: TextStyle(
                                  color: AppColors.kSecondary,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                            Icon(
                              Icons.arrow_forward,
                              color: AppColors.kSecondary,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
