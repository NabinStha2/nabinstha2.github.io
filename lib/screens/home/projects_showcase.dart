import 'package:flutter/material.dart';
import 'package:my_portfolio/app/configs/dimensions.dart';
import 'package:my_portfolio/app/extensions/extensions.dart';
import 'package:my_portfolio/widgets/responsive_builder.dart';
import 'package:visibility_detector/visibility_detector.dart';

import '../../app/configs/colors.dart';
import '../../app/configs/data.dart';
import '../../widgets/animated_positioned_text.dart';
import '../../widgets/animated_text_slide_box_transition.dart';
import '../../widgets/project_item.dart';

class NavigationArguments {
  bool showUnVeilPageAnimation;
  bool reverseAnimationOnPop;

  NavigationArguments({
    this.showUnVeilPageAnimation = true,
    this.reverseAnimationOnPop = true,
  });
}

class ProjectsShowcase extends StatefulWidget {
  const ProjectsShowcase({super.key});

  @override
  State<ProjectsShowcase> createState() => _ProjectsShowcaseState();
}

class _ProjectsShowcaseState extends State<ProjectsShowcase>
    with SingleTickerProviderStateMixin {
  GlobalKey key = GlobalKey();
  late AnimationController _recentWorksController;
  late NavigationArguments _arguments;

  @override
  void initState() {
    _arguments = NavigationArguments();

    _recentWorksController = AnimationController(
      vsync: this,
      duration: duration1000,
    );

    super.initState();
  }

  @override
  void dispose() {
    _recentWorksController.dispose();
    super.dispose();
  }

  void getArguments() {
    final Object? args = ModalRoute.of(context)!.settings.arguments;
    // if page is being loaded for the first time, args will be null.
    // if args is null, I set boolean values to run the appropriate animation
    // In this case, if null run loading animation, if not null run the unveil animation
    if (args == null) {
      _arguments.showUnVeilPageAnimation = false;
    } else {
      _arguments = args as NavigationArguments;
    }
  }

  @override
  Widget build(BuildContext context) {
    getArguments();
    double projectItemHeight = context.screenHeight * 0.4;
    double subHeight = (3 / 4) * projectItemHeight;
    double extra = projectItemHeight - subHeight;
    TextStyle? textButtonStyle = context.titleMedium.copyWith(
      color: AppColors.black,
      fontSize: ResponsiveBuilder.getSize(
        context: context,
        mobileSize: s30,
        tabletSize: s36,
        desktopSize: s40,
      ),
      height: 2.0,
    );
    EdgeInsets margin = EdgeInsets.only(
      left: ResponsiveBuilder.getSize(
        context: context,
        mobileSize: context.screenWidth * 0.1,
        tabletSize: context.screenWidth * 0.15,
        desktopSize: context.screenWidth * 0.15,
      ),
    );

    return Column(
      children: [
        VisibilityDetector(
          key: const Key('recent-projects'),
          onVisibilityChanged: (visibilityInfo) {
            double visiblePercentage = visibilityInfo.visibleFraction * 100;
            if (visiblePercentage > 45) {
              _recentWorksController.forward();
            }
          },
          child: Container(
            key: key,
            padding: context.symmetricPercentPadding(
              hPercent: ResponsiveBuilder.getSize(
                context: context,
                mobileSize: s2,
                tabletSize: s4,
                desktopSize: s10,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AnimatedTextSlideBoxTransition(
                  controller: _recentWorksController,
                  text: "Crafted with love",
                  textStyle: context.titleLarge,
                  coverColor: Theme.of(context).scaffoldBackgroundColor,
                ),
                AnimatedPositionedText(
                  controller: CurvedAnimation(
                    parent: _recentWorksController,
                    curve:
                        const Interval(0.6, 1.0, curve: Curves.fastOutSlowIn),
                  ),
                  text: "Here is selection of my recent projects.",
                  textStyle: context.textTheme().bodyMedium?.copyWith(
                        fontSize: ResponsiveBuilder.getSize(
                          context: context,
                          mobileSize: s16,
                          desktopSize: s16,
                        ),
                        height: 2,
                        fontWeight: FontWeight.w400,
                      ),
                ),
              ],
            ),
          ),
        ),
        verticalSpaceMedium,
        ResponsiveBuilder(
          mobileBuilder: (BuildContext context, BoxConstraints constraints) {
            return Column(
              children: _buildProjectsForMobile(
                data: Data.recentWorks,
                projectHeight: projectItemHeight.toInt(),
                subHeight: subHeight.toInt(),
              ),
            );
          },
          desktopBuilder: (BuildContext context, BoxConstraints constraints) {
            return SizedBox(
              height: (subHeight * (Data.recentWorks.length)) + extra,
              child: Stack(
                children: _buildRecentProjects(
                  data: Data.recentWorks,
                  projectHeight: projectItemHeight.toInt(),
                  subHeight: subHeight.toInt(),
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  List<Widget> _buildRecentProjects({
    required List<ProjectItemData> data,
    required int projectHeight,
    required int subHeight,
  }) {
    List<Widget> items = [];
    int margin = subHeight * (data.length - 1);
    for (int index = data.length - 1; index >= 0; index--) {
      items.add(
        Container(
          margin: EdgeInsets.only(top: margin.toDouble()),
          child: ProjectItemLg(
            projectNumber: index + 1 > 9 ? "${index + 1}" : "0${index + 1}",
            imageUrl: data[index].image,
            projectItemheight: projectHeight.toDouble(),
            subheight: subHeight.toDouble(),
            backgroundColor: AppColors.kSecondary.withOpacity(0.35),
            title: data[index].title.toLowerCase(),
            subtitle: data[index].category,
            containerColor: data[index].primaryColor,
            onTap: () {
              // Functions.navigateToProject(
              //   context: context,
              //   dataSource: data,
              //   currentProject: data[index],
              //   currentProjectIndex: index,
              // );
            },
          ),
        ),
      );
      margin -= subHeight;
    }
    return items;
  }

  List<Widget> _buildProjectsForMobile({
    required List<ProjectItemData> data,
    required int projectHeight,
    required int subHeight,
  }) {
    List<Widget> items = [];

    for (int index = 0; index < data.length; index++) {
      items.add(
        ProjectItemSm(
          projectNumber: index + 1 > 9 ? "${index + 1}" : "0${index + 1}",
          imageUrl: data[index].image,
          title: data[index].title.toLowerCase(),
          subtitle: data[index].category,
          containerColor: data[index].primaryColor,
          onTap: () {
            // Functions.navigateToProject(
            //   context: context,
            //   dataSource: data,
            //   currentProject: data[index],
            //   currentProjectIndex: index,
            // );
          },
        ),
      );
      items.add(verticalSpaceMedium);
    }
    return items;
  }
}
