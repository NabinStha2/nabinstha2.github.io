import 'package:flutter/material.dart';

import '../../app/configs/colors.dart';
import '../../app/configs/dimensions.dart';

class SocialData {
  final IconData iconData;
  final String url;
  final String name;
  final Color? color;

  SocialData({
    required this.name,
    required this.iconData,
    required this.url,
    this.color = AppColors.white,
  });
}

class Socials extends StatelessWidget {
  Socials({
    super.key,
    required this.socialData,
    this.size = s18,
    this.color = AppColors.white,
    this.spacing = s40,
    this.runSpacing = s40,
    this.isHorizontal = true,
  }) : assert(socialData.isNotEmpty);

  final List<SocialData> socialData;
  final double size;
  final Color color;
  final double spacing;
  final double runSpacing;
  final bool isHorizontal;

  @override
  Widget build(BuildContext context) {
    return Container(
      child: isHorizontal
          ? Wrap(
              spacing: spacing,
              runSpacing: runSpacing,
              children: _buildSocialIcons(socialData),
            )
          : Column(
              children: _buildSocialIcons(socialData),
            ),
    );
  }

  List<Widget> _buildSocialIcons(List<SocialData> socialData) {
    List<Widget> items = [];

    for (int index = 0; index < socialData.length; index++) {
      items.add(
        InkWell(
          onTap: () {
            // Functions.launchUrl(socialData[index].url);
          },
          child: Icon(
            socialData[index].iconData,
            color: socialData[index].color ?? color,
            size: size,
          ),
        ),
      );

      // if it is vertical, add spaces
      if (!isHorizontal) {
        items.add(verticalSpaceLarge);
      }
    }

    return items;
  }
}
