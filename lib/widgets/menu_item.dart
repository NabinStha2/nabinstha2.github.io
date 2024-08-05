import 'package:flutter/material.dart';
import 'package:my_portfolio/app/configs/colors.dart';
import 'package:my_portfolio/app/extensions/extensions.dart';
import 'package:my_portfolio/widgets/responsive_builder.dart';

import '../app/configs/dimensions.dart';

class MenuItem extends StatelessWidget {
  const MenuItem({
    super.key,
    required this.label,
    this.isHovered = false,
    required this.index,
    required this.height,
    required this.onTap,
  });

  final String label;
  final bool isHovered;
  final int index;
  final double height;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    TextStyle menuLabelStyle = ResponsiveBuilder.getSize(
      context: context,
      mobileSize: Theme.of(context).textTheme.bodyLarge,
      tabletSize: Theme.of(context).textTheme.titleSmall,
      desktopSize: Theme.of(context).textTheme.titleMedium,
    );
    TextStyle hoverMenuLabelStyle = ResponsiveBuilder.getSize(
      context: context,
      mobileSize: Theme.of(context).textTheme.titleSmall,
      tabletSize: Theme.of(context).textTheme.titleMedium,
      desktopSize: Theme.of(context).textTheme.headlineSmall,
    );
    double stickWidth = ResponsiveBuilder.getSize(
      context: context,
      mobileSize: s50,
      tabletSize: s70,
      desktopSize: s100,
    );

    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: const BoxDecoration(
          border: Border(),
        ),
        child: Row(
          children: <Widget>[
            AnimatedContainer(
              duration: duration100,
              curve: Curves.easeInOut,
              width: isHovered ? stickWidth : s0,
              height: s3,
              decoration: BoxDecoration(
                color: AppColors.kBlack,
                borderRadius: BorderRadius.circular(s5),
              ),
            ),
            horizontalSpaceMedium,
            AnimatedDefaultTextStyle(
              style: isHovered
                  ? Theme.of(context).textTheme.bodyLarge!.copyWith(
                        fontWeight: FontWeight.bold,
                      )
                  : Theme.of(context).textTheme.bodySmall!,
              duration: duration100,
              child: Text('${index + 1}'.prefixZero())
                  .addOpacity(opacity: isHovered ? s1 : s05),
            ),
            horizontalSpaceMedium,
            AnimatedDefaultTextStyle(
              style: isHovered ? hoverMenuLabelStyle : menuLabelStyle,
              duration: duration100,
              child: Text(label).addOpacity(opacity: isHovered ? s1 : s05),
            ),
          ],
        ),
      ),
    );
  }
}
