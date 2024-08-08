import 'package:flutter/material.dart';
import 'package:my_portfolio/app/configs/data.dart';
import 'package:my_portfolio/app/extensions/extensions.dart';
import 'package:my_portfolio/widgets/responsive_builder.dart';
import 'package:visibility_detector/visibility_detector.dart';

import '../../app/configs/colors.dart';
import '../../app/configs/dimensions.dart';
import '../../app/configs/text.dart';
import '../../widgets/animated_text_slide_box_transition.dart';
import 'widgets/animated_background_circle.dart';
import 'widgets/animated_project_card.dart';
import 'widgets/project_scroll_icons.dart';

class ProjectListPage extends StatefulWidget {
  const ProjectListPage({super.key});

  @override
  State<ProjectListPage> createState() => _ProjectListPageState();
}

class _ProjectListPageState extends State<ProjectListPage>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late AnimationController _labelController;
  late AnimationController _projectSlideController;
  late AnimationController _projectRotateController;
  late AnimationController _slideOpacityController;
  late AnimationController _toolOpacityController;
  final List<AnimationController> _toolAnimations = [];
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: duration1000)
      ..addListener(controllerListener);
    _projectSlideController =
        AnimationController(vsync: this, duration: duration3000)
          ..addStatusListener(projectSlideListener);
    _slideOpacityController =
        AnimationController(vsync: this, duration: duration500);
    _toolOpacityController =
        AnimationController(vsync: this, duration: duration500)
          ..addStatusListener(toolOpacityListener);
    _labelController = AnimationController(vsync: this, duration: duration2000);
    // for (var _ in kaTools) {
    //   _toolAnimations.add(
    //     AnimationController(
    //       vsync: this,
    //       duration: duration500,
    //     ),
    //   );
    // }
    _projectRotateController = AnimationController(
      vsync: this,
      duration: duration2000,
    )
      ..forward()
      ..addStatusListener(projectRotateListener);
  }

  void controllerListener() {
    if (_controller.value > 0.95) {
      _labelController.forward();
      _toolOpacityController.forward();
    }
    if (_controller.value > 0.6) {
      _projectSlideController.forward();
    }
  }

  void toolOpacityListener(AnimationStatus status) {
    for (int i = 0; i < _toolAnimations.length; i++) {
      Future.delayed(Duration(milliseconds: d50 * i), () {
        _toolAnimations[i].forward();
      });
    }
  }

  void projectRotateListener(AnimationStatus status) {
    if (status == AnimationStatus.completed) {
      _projectRotateController.reverse();
    }
  }

  void projectSlideListener(AnimationStatus status) {
    if (status == AnimationStatus.completed) {
      _slideOpacityController.forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _labelController.dispose();
    _projectSlideController.dispose();
    _slideOpacityController.dispose();
    _toolOpacityController.dispose();
    _projectRotateController.dispose();
    for (var toolAnimation in _toolAnimations) {
      toolAnimation.dispose();
    }
    super.dispose();
  }

  Animation<Offset> get projectSlideAnimation => Tween<Offset>(
        begin: const Offset(1, 0),
        end: Offset.zero,
      ).animate(
        CurvedAnimation(
          parent: _projectSlideController,
          curve: Curves.easeInOut,
        ),
      );

  @override
  Widget build(BuildContext context) {
    double cardWidth = context.percentWidth(
      ResponsiveBuilder.getSize(
        context: context,
        mobileSize: s70,
        tabletSize: s70,
        desktopSize: s20,
      ),
    );

    return VisibilityDetector(
      key: const ValueKey("project_list"),
      onVisibilityChanged: (info) {
        if (info.visibleFraction > 0.5) {
          _controller.forward();
        }
      },
      child: SizedBox(
        width: context.screenWidth,
        height: context.screenHeight,
        child: Stack(
          fit: StackFit.loose,
          alignment: AlignmentDirectional.topStart,
          children: <Widget>[
            Align(
              alignment: Alignment.center,
              child: AnimatedBackgroundCircle(
                animation: _controller,
                targetWidth: context.screenWidth,
                targetHeight: context.screenHeight,
              ),
            ),
            Padding(
              padding: context.symmetricPercentPadding(
                hPercent: s5,
                vPercent: ResponsiveBuilder.getSize(
                  context: context,
                  mobileSize: s14,
                  tabletSize: s14,
                  desktopSize: s10,
                ),
              ),
              child: Align(
                alignment: Alignment.topLeft,
                child: AnimatedTextSlideBoxTransition(
                  controller: _labelController,
                  text: ksCraftedProjects,
                  coverColor: AppColors.kSecondary,
                  textStyle: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                ),
              ),
            ),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Expanded(
                  child: noSpace,
                ),
                Expanded(
                  flex: 2,
                  child: SizedBox(
                    width: double.maxFinite,
                    child: SlideTransition(
                      position: projectSlideAnimation,
                      child: HorizontalProjectList(
                        controller: _projectRotateController,
                        scrollController: _scrollController,
                      ),
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: FadeTransition(
                    opacity: _slideOpacityController,
                    child: ProjectScrollIcons(
                      scrollController: _scrollController,
                      cardWidth: cardWidth,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class HorizontalProjectList extends StatelessWidget {
  const HorizontalProjectList({
    super.key,
    required this.controller,
    required this.scrollController,
  });

  final AnimationController controller;
  final ScrollController scrollController;

  @override
  Widget build(BuildContext context) {
    return ListView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      controller: scrollController,
      shrinkWrap: true,
      children: <Widget>[
        ...List.generate(
          Data.recentWorks.length,
          (index) {
            double startAngle = s10;
            double endAngle = -s10;
            if (index % 2 == 0) {
              double tempAngle = startAngle;
              startAngle = endAngle;
              endAngle = tempAngle;
            }
            return AnimatedProjectCard(
              bgColor: AppColors.kDeepBlack,
              animation: controller,
              startAngle: startAngle,
              endAngle: endAngle,
              index: index + 1,
              project: Data.recentWorks[index],
            );
          },
        ),
      ],
    );
  }
}
