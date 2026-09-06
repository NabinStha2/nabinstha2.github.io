import 'package:flutter/material.dart';
import 'package:my_portfolio/app/extensions/extensions.dart';
import 'package:my_portfolio/widgets/responsive_builder.dart';

import '../../app/configs/colors.dart';
import '../../app/configs/dimensions.dart';
import '../../app/configs/text.dart';
import '../../widgets/animated_slide_box.dart';
import '../../widgets/animated_text_slide_box_transition.dart';

class ExperienceTitlePage extends StatefulWidget {
  const ExperienceTitlePage({super.key});

  @override
  State<ExperienceTitlePage> createState() => _ProjectTitlePageState();
}

class _ProjectTitlePageState extends State<ExperienceTitlePage>
    with TickerProviderStateMixin {
  late AnimationController _titleController;
  late AnimationController _stickController;

  @override
  void initState() {
    super.initState();
    _titleController = AnimationController(vsync: this, duration: duration2000)
      ..forward();
    _stickController = AnimationController(vsync: this, duration: duration2000)
      ..repeat();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _stickController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final svgSize = ResponsiveBuilder.getSize(
      context: context,
      mobileSize: context.percentHeight(s20),
      tabletSize: context.percentHeight(s20),
      desktopSize: context.percentHeight(s30),
    );

    return SizedBox(
      width: context.screenWidth,
      height: context.screenHeight - context.appBarTheme().toolbarHeight!,
      child: Stack(
        alignment: Alignment.center,
        children: <Widget>[
          // SvgPicture.asset(
          //   kaComplexity,
          //   semanticsLabel: 'Complexity SVG',
          //   width: svgSize,
          //   height: svgSize,
          // )
          //     .addPadding(
          //       edgeInsets: context.percentPadding(
          //         r: s5,
          //         t: s5,
          //       ),
          //     )
          //     .addAlign(alignment: Alignment.topRight),
          Align(
            alignment: Alignment.center,
            child: AnimatedTextSlideBoxTransition(
              controller: _titleController,
              text: ksExperience,
              coverColor: AppColors.kPrimary,
              maxLines: 2,
              textAlign: TextAlign.center,
              textStyle: ResponsiveBuilder.getSize(
                context: context,
                mobileSize: Theme.of(context).textTheme.titleSmall,
                tabletSize: Theme.of(context).textTheme.titleSmall,
                desktopSize: Theme.of(context).textTheme.headlineMedium,
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: AnimatedSlideBox(
              controller: _stickController,
              height: context.percentHeight(s30),
              isVertical: true,
              coverColor: AppColors.kPrimary,
              visibleBoxCurve: Curves.fastLinearToSlowEaseIn,
              width: s6,
            ),
          ),
        ],
      ),
    );
  }
}
