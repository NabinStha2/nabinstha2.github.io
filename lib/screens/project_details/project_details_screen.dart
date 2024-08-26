import 'dart:async';

import 'package:flutter/material.dart';
import 'package:my_portfolio/app/configs/colors.dart';
import 'package:my_portfolio/app/extensions/extensions.dart';
import 'package:my_portfolio/widgets/project_item.dart';
import 'package:my_portfolio/widgets/responsive_builder.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:url_launcher/url_launcher_string.dart';
import 'package:visibility_detector/visibility_detector.dart';

import '../../app/configs/dimensions.dart';
import '../../app/configs/icons.dart';
import '../../app/configs/images.dart';
import '../../app/configs/strings.dart';
import '../../widgets/animated_bubble_button.dart';
import '../../widgets/animated_positioned_text.dart';
import '../../widgets/animated_positioned_widget.dart';
import '../../widgets/animated_text_slide_box_transition.dart';
import '../../widgets/animated_vertical_stick.dart';
import '../../widgets/content_area.dart';
import '../../widgets/menu_button.dart';

part 'about_project.dart';

class ProjectDetailsScreen extends StatefulWidget {
  const ProjectDetailsScreen({
    super.key,
    required this.project,
  });

  final ProjectItemData project;

  @override
  State<ProjectDetailsScreen> createState() => _ProjectDetailsScreenState();
}

class _ProjectDetailsScreenState extends State<ProjectDetailsScreen>
    with TickerProviderStateMixin {
  late AnimationController _appBarController;
  late AnimationController _mouseIconController;
  late AnimationController _stickController;
  late AnimationController _titleController;
  late Animation<Offset> _appBarAnimation;
  late Animation<double> _mouseOpacityAnimation;
  late AnimationController _aboutProjectController;
  late AnimationController _projectDataController;

  final GlobalKey _key = GlobalKey();

  @override
  void initState() {
    super.initState();
    _appBarController = AnimationController(vsync: this, duration: duration500);
    _stickController = AnimationController(vsync: this, duration: duration2000);
    _titleController = AnimationController(vsync: this, duration: duration1000);
    _mouseIconController =
        AnimationController(vsync: this, duration: duration500);
    _aboutProjectController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );
    _projectDataController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );

    _appBarAnimation = Tween<Offset>(
      begin: const Offset(0.0, -1.0),
      end: Offset.zero,
    ).animate(_appBarController);
    _mouseOpacityAnimation =
        Tween<double>(begin: s0, end: s1).animate(_mouseIconController);
    Future.delayed(duration2000, () {
      _appBarController.forward();
      _appBarController.addStatusListener(_appBarListener);
      _mouseIconController.forward();
      _stickController.repeat(
        reverse: true,
      );
    });
  }

  void _appBarListener(AnimationStatus status) {
    if (status == AnimationStatus.completed) {
      _titleController.forward();
    }
  }

  @override
  void dispose() {
    _appBarController.dispose();
    _mouseIconController.dispose();
    _stickController.dispose();
    _titleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ProjectItemData project = widget.project;
    EdgeInsetsGeometry padding = EdgeInsets.only(
      left: ResponsiveBuilder.getSize(
        context: context,
        mobileSize: context.screenWidth * 0.1,
        desktopSize: context.screenWidth * 0.15,
      ),
      right: ResponsiveBuilder.getSize(
        context: context,
        mobileSize: context.screenWidth * 0.1,
        desktopSize: context.screenWidth * 0.25,
      ),
    );
    double contentAreaWidth = ResponsiveBuilder.getSize(
      context: context,
      mobileSize: context.screenWidth * 0.6,
      desktopSize: context.screenWidth * 0.8,
    );

    return Scaffold(
      key: _key,
      body: ListView(
        physics: const BouncingScrollPhysics(),
        children: [
          Stack(
            children: [
              Positioned(
                left: s0,
                right: s0,
                bottom: s0,
                top: s20,
                child: Hero(
                  tag: project.title,
                  child: Image.asset(
                    project.image,
                    width: context.percentWidth(
                      ResponsiveBuilder.getSize(
                          context: context,
                          mobileSize: s20,
                          tabletSize: s20,
                          desktopSize: s30),
                    ),
                    height: context.percentHeight(s30),
                  ),
                ),
              ),
              SizedBox(
                width: context.screenWidth,
                height: context.screenHeight,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      height: s100,
                      width: context.screenWidth,
                      color: AppColors.kTransparent,
                      padding: context.symmetricPadding(
                        h: ResponsiveBuilder.getSize(
                          context: context,
                          mobileSize: s5,
                          tabletSize: s5,
                          desktopSize: s50,
                        ),
                      ),
                      child: SlideTransition(
                        position: _appBarAnimation,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: <Widget>[
                            AnimatedTextSlideBoxTransition(
                              controller: _titleController,
                              text: project.title,
                              maxLines: 3,
                              textStyle: ResponsiveBuilder.getSize(
                                context: context,
                                mobileSize:
                                    Theme.of(context).textTheme.bodyLarge,
                                tabletSize:
                                    Theme.of(context).textTheme.bodyLarge,
                                desktopSize:
                                    Theme.of(context).textTheme.labelLarge,
                              ),
                              coverColor: AppColors.kPrimary,
                            ),
                            MenuButton(
                              onPressed: () {
                                Navigator.of(context).pop();
                              },
                              hasMenuTapped: true,
                              menuButtonController: _appBarController,
                            ),
                          ],
                        ),
                      ),
                    ),
                    Padding(
                      padding: context.symmetricPadding(
                        h: s40,
                      ),
                      child: Align(
                        alignment: Alignment.bottomRight,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            FadeTransition(
                              opacity: _mouseOpacityAnimation,
                              child: const Icon(
                                kiMouseScroll,
                                size: s38,
                              ).addPadding(
                                edgeInsets: context.symmetricPadding(
                                  v: s20,
                                ),
                              ),
                            ),
                            AnimatedVerticalStick(
                              controller: _stickController,
                            ),
                          ],
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ],
          ),
          // ProjectOverview(
          //   project: project,
          // ),
          VisibilityDetector(
            key: const Key('about-project'),
            onVisibilityChanged: (visibilityInfo) {
              double visiblePercentage = visibilityInfo.visibleFraction * 100;
              if (visiblePercentage > 40) {
                _aboutProjectController.forward();
              }
            },
            child: Padding(
              padding: padding,
              child: ContentArea(
                width: contentAreaWidth,
                child: Aboutproject(
                  projectData: project,
                  controller: _aboutProjectController,
                  projectDataController: _projectDataController,
                  width: contentAreaWidth,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
