import 'package:flutter/material.dart';
import 'package:my_portfolio/app/extensions/extensions.dart';
import 'package:my_portfolio/screens/home/socials.dart';
import 'package:my_portfolio/widgets/responsive_builder.dart';
import 'package:visibility_detector/visibility_detector.dart';

import '../../app/configs/colors.dart';
import '../../app/configs/data.dart';
import '../../app/configs/dimensions.dart';
import '../../app/configs/images.dart';
import '../../app/configs/strings.dart';
import '../../widgets/animated_bubble_button.dart';
import '../../widgets/animated_positioned_text.dart';
import '../../widgets/animated_positioned_widget.dart';
import '../../widgets/custom_slider.dart';

class AnimatedFooter extends StatefulWidget {
  const AnimatedFooter({
    super.key,
    this.height,
    this.width,
    this.backgroundColor = AppColors.black,
  });

  final double? width;
  final double? height;
  final Color backgroundColor;

  @override
  _AnimatedFooterState createState() => _AnimatedFooterState();
}

class _AnimatedFooterState extends State<AnimatedFooter>
    with TickerProviderStateMixin {
  late AnimationController controller;

  late AnimationController _slideController;
  final List<Interval> _itemSlideIntervals = [];
  double screenHeight = 0.0;
  double sectorHeight = 0.0;
  int sectors = 3;
  bool showOtherSection = false;

  Duration get staggeredDuration => duration100;

  Duration get itemSlideDuration => duration1000;

  Duration get labelDuration => duration1000;

  Duration get slideDuration =>
      staggeredDuration + (staggeredDuration * sectors) + itemSlideDuration;

  List<Color> get sectorColors => [
        AppColors.kBlack,
        AppColors.kBlack,
        AppColors.kBlack,
      ];

  List<Color> get smallSectorColors => [
        AppColors.kBlack,
        AppColors.kBlack,
        AppColors.kBlack,
      ];

  void createStaggeredIntervals() {
    for (int i = 0; i < sectors; i++) {
      final Duration start = staggeredDuration + (staggeredDuration * i);
      final Duration end = start + itemSlideDuration;
      _itemSlideIntervals.add(
        Interval(
          start.inMilliseconds / slideDuration.inMilliseconds,
          end.inMilliseconds / slideDuration.inMilliseconds,
        ),
      );
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    createStaggeredIntervals();
    screenHeight = context.screenHeight - context.percentHeight(s20);
    sectorHeight = screenHeight / sectors;
    _slideController = AnimationController(
      duration: slideDuration,
      vsync: this,
    )..addListener(_slideControllerListener);
    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
  }

  void _slideControllerListener() {
    if (_slideController.isCompleted) {
      setState(() {
        showOtherSection = true;
      });
      controller.forward();
    } else if (_slideController.isDismissed) {
      controller.reset();
    }
  }

  @override
  void dispose() {
    controller.dispose();
    _slideController.dispose();
    super.dispose();
  }

  Widget _sectorWidgets() {
    return <Widget>[
      ...List.generate(
        sectors,
        (index) => CustomSlider(
          width: context.screenWidth,
          height: sectorHeight,
          color: ResponsiveBuilder.getSize(
            context: context,
            mobileSize: smallSectorColors[index],
            tabletSize: sectorColors[index],
            desktopSize: sectorColors[index],
          ),
          animation: _slideController.view,
          interval: _itemSlideIntervals[index],
        ).addExpanded(),
      ),
    ].addColumn(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      crossAxisAlignment: CrossAxisAlignment.start,
    );
  }

  @override
  Widget build(BuildContext context) {
    double circleImageSize = ResponsiveBuilder.getSize(
      context: context,
      mobileSize: 150,
      tabletSize: 150,
      desktopSize: 200,
    );
    TextStyle? style = context.bodyMedium.copyWith(
      color: AppColors.accentColor,
      fontSize: s14,
    );
    TextStyle? titleStyle = context.bodyMedium.copyWith(
      color: AppColors.accentColor,
      fontSize: ResponsiveBuilder.getSize(
        context: context,
        mobileSize: s28,
        tabletSize: s48,
        desktopSize: s56,
      ),
    );
    TextStyle? subtitleStyle = style.copyWith(
      color: AppColors.grey550,
      fontSize: s18,
      fontWeight: FontWeight.w400,
    );

    return SizedBox(
      width: widget.width ?? context.screenWidth,
      height: widget.height ?? context.screenHeight * 0.8,
      // color: widget.backgroundColor,
      child: VisibilityDetector(
        key: const Key('animated-footer'),
        onVisibilityChanged: (visibilityInfo) {
          double visiblePercentage = visibilityInfo.visibleFraction * 100;
          if (visiblePercentage > 25) {
            _slideController.forward();
          }
        },
        child: Stack(
          fit: StackFit.loose,
          alignment: Alignment.topLeft,
          children: [
            _sectorWidgets(),
            Visibility(
              visible: showOtherSection,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Spacer(flex: 2),
                  SizedBox(
                    height: circleImageSize,
                    child: Stack(
                      children: [
                        Positioned(
                          right: ResponsiveBuilder.getSize(
                            context: context,
                            mobileSize: context.screenWidth * 0.2,
                            tabletSize: context.screenWidth * 0.2,
                            desktopSize: context.screenWidth * 0.3,
                          ),
                          child: AnimatedPositionedWidget(
                            controller: CurvedAnimation(
                              parent: controller,
                              curve: Curves.fastOutSlowIn,
                            ),
                            width: circleImageSize,
                            height: circleImageSize,
                            child: Image.asset(
                              ImagePath.CIRCLE,
                              color: AppColors.white,
                            ),
                          ),
                        ),
                        Center(
                          child: AnimatedPositionedText(
                            text: StringConst.WORK_TOGETHER,
                            textAlign: TextAlign.center,
                            textStyle: titleStyle,
                            controller: CurvedAnimation(
                              parent: controller,
                              curve: Curves.fastOutSlowIn,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                  verticalSpaceMassive,
                  AnimatedBubbleButton(
                    title: StringConst.SAY_HELLO.toUpperCase(),
                    onTap: () {
                      // Navigator.pushNamed(context, ContactPage.contactPageRoute);
                    },
                  ),
                  const Spacer(flex: 3),
                  ResponsiveBuilder(
                    mobileBuilder: (context, constraints) {
                      return const Column(
                        children: [
                          SimpleFooterSm(),
                          verticalSpaceMedium,
                        ],
                      );
                    },
                    desktopBuilder: (context, constraints) {
                      return const Column(
                        children: [
                          SimpleFooterLg(),
                          verticalSpaceMedium,
                        ],
                      );
                    },
                  ),
                  const Spacer(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SimpleFooterSm extends StatelessWidget {
  const SimpleFooterSm({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    TextStyle? style = context.bodyMedium.copyWith(
      color: AppColors.accentColor,
      fontSize: s14,
    );
    return Column(
      children: [
        Socials(socialData: Data.socialData),
        verticalSpaceMassive,
        // Row(
        //   mainAxisAlignment: MainAxisAlignment.center,
        //   children: [
        //     Text(
        //       StringConst.COPYRIGHT,
        //       style: style,
        //     ),
        //   ],
        // ),
        // verticalSpaceMedium,
        // Row(
        //   mainAxisAlignment: MainAxisAlignment.center,
        //   children: [
        //     InkWell(
        //       onTap: () {
        //         // Functions.launchUrl(StringConst.DESIGN_LINK);
        //       },
        //       child: AnimatedLineThroughText(
        //         text: StringConst.DESIGNED_BY,
        //         isUnderlinedByDefault: true,
        //         isUnderlinedOnHover: false,
        //         hoverColor: AppColors.white,
        //         coverColor: AppColors.black,
        //         textStyle: style.copyWith(
        //           decoration: TextDecoration.underline,
        //         ),
        //       ),
        //     ),
        //   ],
        // ),
        verticalSpaceMedium,
        // BuiltWithFlutter(),
      ],
    );
  }
}

class SimpleFooterLg extends StatelessWidget {
  const SimpleFooterLg({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    TextStyle? style = context.bodyMedium.copyWith(
      color: AppColors.accentColor,
      fontSize: s14,
    );
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Socials(socialData: Data.socialData),
          ],
        ),
        verticalSpaceLarge,
        // Row(
        //   mainAxisAlignment: MainAxisAlignment.center,
        //   children: [
        //     Text(
        //       StringConst.COPYRIGHT,
        //       style: style,
        //     ),
        //     horizontalSpaceMedium,
        //     InkWell(
        //       onTap: () {
        //         // Functions.launchUrl(StringConst.DESIGN_LINK);
        //       },
        //       child: AnimatedLineThroughText(
        //         text: "Designed by",
        //         isUnderlinedByDefault: true,
        //         isUnderlinedOnHover: false,
        //         hoverColor: AppColors.white,
        //         coverColor: AppColors.black,
        //         textStyle: style.copyWith(
        //           decoration: TextDecoration.underline,
        //         ),
        //       ),
        //     ),
        //   ],
        // ),
        verticalSpaceMedium,
      ],
    );
  }
}
