import 'package:flutter/material.dart';
import 'package:my_portfolio/app/configs/colors.dart';
import 'package:my_portfolio/app/extensions/extensions.dart';
import 'package:my_portfolio/screens/project_details/project_details_screen.dart';
import 'package:my_portfolio/widgets/responsive_builder.dart';

import '../../../app/configs/dimensions.dart';
import '../../../app/route/route_transitions.dart';
import '../../../app/route/routes.dart';
import '../../../widgets/project_item.dart';

class AnimatedProjectCard extends AnimatedWidget {
  const AnimatedProjectCard({
    super.key,
    required this.animation,
    this.startAngle = 10,
    this.endAngle = -10,
    required this.bgColor,
    required this.project,
    this.index = 0,
  }) : super(listenable: animation);
  final Animation<double> animation;
  final double startAngle;
  final double endAngle;
  final Color bgColor;
  final int index;
  final ProjectItemData project;

  Animation<double> get rotateAnimation =>
      Tween<double>(begin: startAngle, end: endAngle).animate(curvedAnimation);

  Animation<double> get curvedAnimation => CurvedAnimation(
        parent: animation,
        curve: Curves.easeInOut,
      );

  void navigateToProjectDetailsPage(BuildContext context) {
    Navigator.of(context).push(
      SlideRouteTransition(
        position: SlidePosition.right,
        enterWidget: ProjectDetailsScreen(
          project: project,
        ),
        settings: RouteSettings(
          name: '${Routes.projectDetails}/${project.title}',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: context.symmetricPercentPadding(
        hPercent: ResponsiveBuilder.getSize(
          context: context,
          mobileSize: s8,
          tabletSize: s8,
          desktopSize: s4,
        ),
        vPercent: ResponsiveBuilder.getSize(
          context: context,
          mobileSize: s4,
          tabletSize: s4,
          desktopSize: s8,
        ),
      ),
      child: RotationTransition(
        turns: AlwaysStoppedAnimation(rotateAnimation.value / 360),
        child: GestureDetector(
          onTap: () => navigateToProjectDetailsPage(context),
          child: Container(
            width: context.percentWidth(
              ResponsiveBuilder.getSize(
                context: context,
                mobileSize: s70,
                tabletSize: s70,
                desktopSize: s20,
              ),
            ),
            height: context.percentHeight(
              ResponsiveBuilder.getSize(
                context: context,
                mobileSize: s100,
                tabletSize: s100,
                desktopSize: s50,
              ),
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(s20),
              color: bgColor,
            ),
            padding: context.allPadding(
              p: s20,
            ),
            child: Opacity(
              opacity: 1 - curvedAnimation.value,
              child: Stack(
                fit: StackFit.loose,
                alignment: AlignmentDirectional.topStart,
                children: [
                  Align(
                    alignment: Alignment.bottomRight,
                    child: Opacity(
                      opacity: 0.5,
                      child: AspectRatio(
                        aspectRatio: 11 / 9,
                        child: Image.asset(
                          project.image,
                        ),
                      ),
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      // Text(
                      //   index > 9 ? "/ $index" : "/ ${"$index".prefixZero()}",
                      //   style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      //         color: AppColors.kWhite,
                      //         fontWeight: FontWeight.w300,
                      //       ),
                      // ),
                      Text(
                        project.title,
                        style: Theme.of(context)
                            .textTheme
                            .bodyLarge
                            ?.copyWith(color: AppColors.kWhite),
                      ),
                      verticalSpaceMedium,
                      Text(
                        project.portfolioDescription,
                        style: const TextStyle(
                          color: AppColors.kWhite,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
