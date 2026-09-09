import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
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

    return IconButton(
      tooltip: 'Nabin Shrestha — Home',
      onPressed: onTap,
      icon: Padding(
        padding: const EdgeInsets.only(left: 8),
        child: SvgPicture.asset(
          kLogo,
          excludeFromSemantics: true,
          width: size,
          height: size,
        ),
      ),
    );
  }
}
