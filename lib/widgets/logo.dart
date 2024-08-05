import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:my_portfolio/app/extensions/extensions.dart';
import 'package:my_portfolio/widgets/responsive_builder.dart';

import '../app/configs/dimensions.dart';
import '../app/configs/medias.dart';

class Logo extends StatelessWidget {
  const Logo({
    super.key,
    required this.onTap,
  });
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    double? size = ResponsiveBuilder.getSize(
      context: context,
      mobileSize: s20,
      tabletSize: s60,
      desktopSize: s80,
    );

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: Transform.scale(
          scaleX: 1,
          child: SvgPicture.asset(
            kLogo,
            semanticsLabel: 'Logo SVG',
            width: size,
            height: size,
          ),
        ).addPadding(edgeInsets: context.padding(l: s10)),
      ),
    );
  }
}
