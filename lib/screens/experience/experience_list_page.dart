import 'package:flutter/material.dart';
import 'package:my_portfolio/app/configs/dimensions.dart';
import 'package:my_portfolio/app/extensions/context_ex.dart';
import 'package:visibility_detector/visibility_detector.dart';

import '../../app/configs/colors.dart';
import '../../app/configs/data.dart';
import '../../widgets/animated_positioned_text.dart';
import '../../widgets/animated_text_slide_box_transition.dart';
import '../../widgets/content_area.dart';
import '../../widgets/content_builder.dart';
import '../../widgets/custom_spacer.dart';
import '../../widgets/responsive_builder.dart';

class ExperienceListPage extends StatefulWidget {
  const ExperienceListPage({super.key});

  @override
  State<ExperienceListPage> createState() => _ExperienceListPageState();
}

class _ExperienceListPageState extends State<ExperienceListPage>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late AnimationController _experience1Controller;
  late AnimationController _experience2Controller;
  late AnimationController _experience3Controller;
  late List<AnimationController> _experienceControllers;

  @override
  void initState() {
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );
    _experience1Controller = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );
    _experience2Controller = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );
    _experience3Controller = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );
    _experienceControllers = [
      _experience1Controller,
      _experience2Controller,
      _experience3Controller,
    ];
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    _experience1Controller.dispose();
    _experience2Controller.dispose();
    _experience3Controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    EdgeInsetsGeometry padding = EdgeInsets.only(
      left: ResponsiveBuilder.getSize(
        context: context,
        mobileSize: context.screenWidth * 0.1,
        tabletSize: context.screenWidth * 0.15,
        desktopSize: context.screenWidth * 0.15,
      ),
      right: ResponsiveBuilder.getSize(
        context: context,
        mobileSize: context.screenWidth * 0.1,
        tabletSize: context.screenWidth * 0.1,
        desktopSize: context.screenWidth * 0.1,
      ),
      top: ResponsiveBuilder.getSize(
        context: context,
        mobileSize: context.screenWidth * 0.15,
        tabletSize: context.screenWidth * 0.15,
        desktopSize: context.screenWidth * 0.15,
      ),
    );

    double contentAreaWidth = ResponsiveBuilder.getSize(
      context: context,
      mobileSize: context.screenWidth * 0.8,
      tabletSize: context.screenWidth * 0.8,
      desktopSize: context.screenWidth * 0.75,
    );

    return Padding(
      padding: padding,
      child: ContentArea(
        width: contentAreaWidth,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: _buildExperienceSection(
            data: Data.experienceData,
            width: contentAreaWidth,
          ),
        ),
      ),
    );
  }

  List<Widget> _buildExperienceSection({
    required List<ExperienceData> data,
    required double width,
  }) {
    final TextTheme textTheme = Theme.of(context).textTheme;
    TextStyle? defaultTitleStyle = textTheme.bodyMedium?.copyWith(
      color: AppColors.black,
      fontSize: ResponsiveBuilder.getSize(
        context: context,
        mobileSize: s18,
        tabletSize: s18,
        desktopSize: s20,
      ),
    );

    List<Widget> items = [];

    for (int index = 0; index < data.length; index++) {
      items.add(
        VisibilityDetector(
          key: Key('experience-section-$index'),
          onVisibilityChanged: (visibilityInfo) {
            double visiblePercentage = visibilityInfo.visibleFraction * 100;
            if (visiblePercentage > 40) {
              _experienceControllers[index].forward();
            }
          },
          child: ContentBuilder(
            controller: _experienceControllers[index],
            number: "/0${index + 1}",
            width: width,
            section: data[index].duration.toUpperCase(),
            heading: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AnimatedTextSlideBoxTransition(
                  controller: _experienceControllers[index],
                  text: data[index].company,
                  coverColor: AppColors.kPrimary,
                  textStyle: ResponsiveBuilder.getSize(
                    context: context,
                    mobileSize: Theme.of(context).textTheme.titleSmall,
                    tabletSize: Theme.of(context).textTheme.titleSmall,
                    desktopSize: Theme.of(context).textTheme.headlineMedium,
                  ),
                ),
                verticalSpaceMedium,
                AnimatedTextSlideBoxTransition(
                  controller: _experienceControllers[index],
                  text: data[index].position,
                  coverColor: AppColors.kPrimary,
                  textStyle: defaultTitleStyle?.copyWith(
                    fontSize: ResponsiveBuilder.getSize(
                      context: context,
                      mobileSize: s16,
                      tabletSize: s16,
                      desktopSize: s18,
                    ),
                    fontWeight: FontWeight.w300,
                  ),
                ),
              ],
            ),
            body: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: _buildRoles(
                roles: data[index].roles,
                controller: _experienceControllers[index],
                width: width * 0.75,
              ),
            ),
          ),
        ),
      );
      items.add(
        const CustomSpacer(heightFactor: 0.1),
      );
    }

    return items;
  }

  List<Widget> _buildRoles({
    required List<String> roles,
    required AnimationController controller,
    required double width,
  }) {
    final TextTheme textTheme = Theme.of(context).textTheme;
    final TextStyle? bodyText1Style = textTheme.bodyMedium?.copyWith(
      fontSize: ResponsiveBuilder.getSize(
        context: context,
        mobileSize: s16,
        tabletSize: s16,
        desktopSize: 17,
      ),
      color: AppColors.grey750,
      fontWeight: FontWeight.w300,
      height: 1.5,
      // letterSpacing: 2,
    );

    List<Widget> items = [];
    for (int index = 0; index < roles.length; index++) {
      items.add(
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.play_arrow_outlined,
              color: AppColors.black,
              size: 12,
            ),
            horizontalSpaceSmall,
            Flexible(
              child: AnimatedPositionedText(
                text: roles[index],
                textStyle: bodyText1Style,
                maxLines: 7,
                width: width,
                controller: CurvedAnimation(
                  parent: controller,
                  curve: Interval(0.6, 1.0, curve: Curves.fastOutSlowIn),
                ),
              ),
            ),
          ],
        ),
      );

      items.add(verticalSpaceMedium);
    }

    return items;
  }
}
