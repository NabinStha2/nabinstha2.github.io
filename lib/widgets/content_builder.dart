import 'package:material_ui/material_ui.dart';
import 'package:my_portfolio/app/configs/dimensions.dart';
import 'package:my_portfolio/widgets/responsive_builder.dart';

import '../app/configs/colors.dart';
import 'animated_text_slide_box_transition.dart';

class ContentBuilder extends StatelessWidget {
  const ContentBuilder({
    super.key,
    required this.width,
    required this.number,
    required this.section,
    required this.body,
    required this.controller,
    this.title = '',
    this.numberStyle,
    this.sectionStyle,
    this.titleStyle,
    this.heading,
    this.footer,
  });

  final double width;
  final AnimationController controller;
  final String number;
  final String section;
  final String? title;
  final TextStyle? numberStyle;
  final TextStyle? sectionStyle;
  final TextStyle? titleStyle;
  final Widget? heading;
  final Widget body;
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    TextStyle? defaultNumberStyle = textTheme.bodyLarge?.copyWith(
      fontSize: s10,
      color: AppColors.black,
      fontWeight: FontWeight.w400,
      height: 2.0,
      letterSpacing: 2,
    );
    TextStyle? defaultSectionStyle = defaultNumberStyle?.copyWith(
      color: AppColors.grey600,
    );
    TextStyle? defaultTitleStyle = textTheme.bodyMedium?.copyWith(
      color: AppColors.black,
      fontSize: ResponsiveBuilder.getSize(
        context: context,
        mobileSize: s16,
        tabletSize: s16,
        desktopSize: s20,
      ),
    );
    return SizedBox(
      width: width,
      child: ResponsiveBuilder(
        mobileBuilder: (BuildContext context, BoxConstraints constraints) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AnimatedTextSlideBoxTransition(
                    coverColor: AppColors.kPrimary,
                    controller: controller,
                    text: number,
                    textStyle: numberStyle ?? defaultNumberStyle,
                  ),
                  horizontalSpaceSmall,
                  AnimatedTextSlideBoxTransition(
                    coverColor: AppColors.kPrimary,
                    controller: controller,
                    text: section,
                    textStyle: sectionStyle ?? defaultSectionStyle,
                  ),
                ],
              ),
              verticalSpaceMedium,
              heading ??
                  AnimatedTextSlideBoxTransition(
                    coverColor: AppColors.kPrimary,
                    controller: controller,
                    text: title!,
                    textStyle: titleStyle ?? defaultTitleStyle,
                  ),
              verticalSpaceMassive,
              body,
              footer ?? const SizedBox(),
            ],
          );
        },
        tabletBuilder: (BuildContext context, BoxConstraints constraints) {
          return Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AnimatedTextSlideBoxTransition(
                      coverColor: AppColors.kPrimary,
                      controller: controller,
                      text: number,
                      textStyle: numberStyle ?? defaultNumberStyle,
                    ),
                    horizontalSpaceLarge,
                    Expanded(
                      child: AnimatedTextSlideBoxTransition(
                        coverColor: AppColors.kPrimary,
                        controller: controller,
                        text: section,
                        textStyle: sectionStyle ?? defaultSectionStyle,
                      ),
                    ),
                  ],
                ),
              ),
              horizontalSpaceEnormous,
              SizedBox(
                width: width * 0.7,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    heading ??
                        AnimatedTextSlideBoxTransition(
                          coverColor: AppColors.kPrimary,
                          controller: controller,
                          text: title!,
                          textStyle: titleStyle ?? defaultTitleStyle,
                        ),
                    verticalSpaceMedium,
                    body,
                    footer ?? const SizedBox(),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
