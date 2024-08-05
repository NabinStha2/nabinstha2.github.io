import 'package:atlas_icons/atlas_icons.dart';
import 'package:flutter/material.dart';
import 'package:my_portfolio/app/configs/colors.dart';
import 'package:my_portfolio/app/extensions/extensions.dart';
import 'package:my_portfolio/widgets/responsive_builder.dart';

import '../app/configs/dimensions.dart';

class MenuButton extends StatefulWidget {
  const MenuButton({
    super.key,
    required this.onPressed,
    this.hasMenuTapped = false,
    required this.menuButtonController,
  });

  final VoidCallback onPressed;
  final bool hasMenuTapped;
  final AnimationController menuButtonController;

  @override
  State<MenuButton> createState() => _MenuButtonState();
}

class _MenuButtonState extends State<MenuButton>
    with SingleTickerProviderStateMixin {
  // late AnimationController _animationController;

  @override
  void initState() {
    // _animationController = AnimationController(
    //     vsync: this, duration: const Duration(milliseconds: 400));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    double? size = ResponsiveBuilder.getSize(
      context: context,
      mobileSize: s30,
      tabletSize: s40,
      desktopSize: s65,
    );

    double? difference = ResponsiveBuilder.getSize(
      context: context,
      mobileSize: s5,
      tabletSize: s10,
      desktopSize: s20,
    );

    return RotationTransition(
      alignment: Alignment.center,
      turns: Tween<double>(
        begin: 1,
        end: 0.75,
      ).animate(widget.menuButtonController),
      child: InkWell(
        onTap: () {
          if (widget.menuButtonController.isCompleted) {
            widget.menuButtonController.reset();
          } else {
            widget.menuButtonController.forward();
          }
          widget.onPressed();
        },
        borderRadius: BorderRadius.circular(s50),
        child: Icon(
          widget.hasMenuTapped ? Atlas.xmark_circle : Atlas.two_line_bold,
          size: (size ?? 0) - (difference ?? 0),
          color: AppColors.kBlack,
        ).addCenter().addContainer(
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
              ),
              width: size,
              height: size,
            ),
      ),
    );
  }
}
