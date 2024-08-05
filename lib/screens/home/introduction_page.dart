import 'package:flutter/material.dart';
import 'package:my_portfolio/app/configs/colors.dart';
import 'package:my_portfolio/app/extensions/extensions.dart';
import 'package:my_portfolio/widgets/responsive_builder.dart';

import '../../app/configs/dimensions.dart';
import '../../app/configs/icons.dart';
import '../../app/configs/medias.dart';
import '../../widgets/animated_text_slide_box_transition.dart';
import '../../widgets/custom_button.dart';

class IntroductionPage extends StatefulWidget {
  const IntroductionPage({super.key, required this.onTapSeeMyWorks});

  final VoidCallback onTapSeeMyWorks;

  @override
  State<IntroductionPage> createState() => _IntroductionPageState();
}

class _IntroductionPageState extends State<IntroductionPage>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late AnimationController _controller2;
  late Animation<double> blueCircleTween;
  late Animation<double> whiteCircleTween;

  bool _isHovered = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: duration3000,
    )..forward();
    _controller2 = AnimationController(
      vsync: this,
      duration: duration3000,
    );
    blueCircleTween = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.fastOutSlowIn,
      ),
    );
    whiteCircleTween = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(
      CurvedAnimation(
        parent: _controller2,
        curve: Curves.fastOutSlowIn,
      ),
    );
    Future.delayed(duration500, () {
      _controller2.forward();
    });
  }

  @override
  void dispose() {
    // _controller.dispose();
    _controller2.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    TextStyle? titleTextStyle = ResponsiveBuilder.getSize(
      context: context,
      mobileSize: Theme.of(context).textTheme.titleMedium,
      tabletSize: Theme.of(context).textTheme.titleLarge,
      desktopSize: Theme.of(context).textTheme.headlineSmall,
    );
    double circleSize = s400;
    bool codeVisibility = ResponsiveBuilder.getSize(
      context: context,
      mobileSize: false,
      tabletSize: true,
      desktopSize: true,
    );

    return Padding(
      padding: context.symmetricPercentPadding(
        hPercent: ResponsiveBuilder.getSize(
          context: context,
          mobileSize: s2,
          tabletSize: s4,
          desktopSize: s10,
        ),
      ),
      child: Stack(
        alignment: Alignment.center,
        fit: StackFit.loose,
        children: <Widget>[
          SizedBox(
            height: context.screenHeight,
            width: context.screenWidth,
            // child: Stack(
            //   fit: StackFit.loose,
            //   children: <Widget>[
            //     buildBlueCircle(),
            //     buildWhiteCircle(),
            //   ],
            // ),
          ),
          Positioned(
            top: 130,
            left: 0,
            right: 0,
            child: SizedBox(
              height: 150,
              width: 150,
              child: Stack(
                fit: StackFit.loose,
                children: <Widget>[
                  buildBlueCircle(),
                  buildWhiteCircle(),
                ],
              ),
            ),
          ),
          Positioned(
            top: 150,
            left: 90,
            child: SizedBox(
              height: 50,
              width: 50,
              child: Stack(
                fit: StackFit.loose,
                children: <Widget>[
                  buildBlueCircle(),
                  buildWhiteCircle(),
                ],
              ),
            ),
          ),
          Positioned(
            top: 350,
            left: 20,
            child: SizedBox(
              height: 50,
              width: 50,
              child: Stack(
                fit: StackFit.loose,
                children: <Widget>[
                  buildBlueCircle(),
                  buildWhiteCircle(),
                ],
              ),
            ),
          ),
          Positioned(
            top: 50,
            left: 1300,
            child: SizedBox(
              height: 50,
              width: 50,
              child: Stack(
                fit: StackFit.loose,
                children: <Widget>[
                  buildBlueCircle(),
                  buildWhiteCircle(),
                ],
              ),
            ),
          ),
          Positioned(
            top: 190,
            left: 1100,
            child: SizedBox(
              height: 50,
              width: 50,
              child: Stack(
                fit: StackFit.loose,
                children: <Widget>[
                  buildBlueCircle(),
                  buildWhiteCircle(),
                ],
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  AnimatedTextSlideBoxTransition(
                    controller: _controller,
                    text: "Hi,",
                    coverColor: Theme.of(context).scaffoldBackgroundColor,
                    textStyle: Theme.of(context).textTheme.titleLarge,
                    maxLines: 10,
                  ),
                  AnimatedTextSlideBoxTransition(
                    controller: _controller,
                    text: "  - I'm Nabin Shrestha!",
                    coverColor: Theme.of(context).scaffoldBackgroundColor,
                    textStyle: Theme.of(context).textTheme.bodyLarge,
                    maxLines: 10,
                  ),
                  AnimatedTextSlideBoxTransition(
                    controller: _controller,
                    text: "  - a passionate mobile engineer",
                    coverColor: Theme.of(context).scaffoldBackgroundColor,
                    textStyle: Theme.of(context).textTheme.bodyLarge,
                    maxLines: 10,
                  ),
                  AnimatedTextSlideBoxTransition(
                    controller: _controller,
                    text: "  - a flutter developer",
                    coverColor: Theme.of(context).scaffoldBackgroundColor,
                    textStyle: Theme.of(context).textTheme.bodyLarge,
                    maxLines: 10,
                  ),
                  verticalSpaceEnormous,
                  CustomButton(
                    label: "See My Work",
                    onPressed: widget.onTapSeeMyWorks,
                    icon: kiArrowForward,
                  ),
                  context.percentSizedBox(
                    pHeight: ResponsiveBuilder.getSize(
                      context: context,
                      mobileSize: s12,
                      desktopSize: s10,
                    ),
                  ),
                  verticalSpaceLarge,
                ],
              ),
              MouseRegion(
                onHover: (PointerEvent event) {
                  setState(() {
                    _isHovered = true;
                  });
                },
                onExit: (PointerEvent event) {
                  setState(() {
                    _isHovered = false;
                  });
                },
                child: Stack(
                  alignment: Alignment.topLeft,
                  fit: StackFit.loose,
                  children: [
                    SizedBox(
                      height: context.screenHeight * 0.55,
                      width: context.screenWidth * 0.25,
                    ),
                    AnimatedPositioned(
                      left: _isHovered ? s20 : s0,
                      top: _isHovered ? s20 : s0,
                      duration: duration300,
                      child: Container(
                        width: context.screenWidth * 0.2,
                        height: context.screenHeight * 0.5,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: AppColors.kBlack,
                            width: 3,
                          ),
                          boxShadow: [
                            BoxShadow(
                              blurRadius: s18,
                              blurStyle: BlurStyle.outer,
                              color: AppColors.kSecondary,
                              spreadRadius: s2,
                              offset: const Offset(0, 0),
                            )
                          ],
                        ),
                      ),
                    ),
                    Positioned(
                      top: s20,
                      left: s20,
                      child: ClipRRect(
                        clipBehavior: Clip.antiAliasWithSaveLayer,
                        borderRadius: BorderRadius.circular(12),
                        child: Image.asset(
                          kMyImage,
                          fit: BoxFit.cover,
                          width: context.screenWidth * 0.2,
                          height: context.screenHeight * 0.5,
                          colorBlendMode: _isHovered
                              ? BlendMode.colorBurn
                              : BlendMode.dstIn,
                          color: AppColors.kPrimary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget buildBlueCircle() {
    return ScaleTransition(
      scale: blueCircleTween,
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.kSecondary,
        ),
      ),
    );
  }

  Widget buildWhiteCircle() {
    return ScaleTransition(
      scale: whiteCircleTween,
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.kWhite,
          boxShadow: [
            BoxShadow(
              offset: const Offset(s0, s0),
              blurRadius: s50,
              spreadRadius: s05,
              color: AppColors.kSecondary,
              blurStyle: BlurStyle.outer,
            ),
          ],
        ),
      ),
    );
  }
}
