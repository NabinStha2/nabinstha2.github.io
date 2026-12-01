import 'package:flutter/material.dart';
import '../app/data/model/portfolio_models.dart';
import 'package:my_portfolio/app/extensions/extensions.dart';
import 'package:my_portfolio/widgets/responsive_builder.dart';

import '../app/configs/colors.dart';
import '../app/configs/dimensions.dart';
import 'animated_bubble_button.dart';

class ProjectItemData {
  ProjectItemData({
    required this.title,
    required this.image,
    required this.coverUrl,
    required this.subtitle,
    required this.portfolioDescription,
    required this.platform,
    required this.primaryColor,
    required this.category,
    this.designer,
    this.heroTag,
    this.projectAssets = const [],
    this.imageSize,
    this.technologyUsed,
    this.verifiedTechnologies = const [],
    this.features = const [],
    this.engineeringNotes = const [],
    this.caseStudy,
    this.screenshotCaptions = const [],
    this.isPublic = false,
    this.isOnPlayStore = false,
    this.isLive = false,
    this.gitHubUrl = "",
    this.hasBeenReleased = true,
    this.playStoreUrl = "",
    this.webUrl = "",
    this.navTitleColor = AppColors.grey600,
    this.navSelectedTitleColor = AppColors.black,
    this.appLogoColor = AppColors.black,
  });

  final Color primaryColor;
  final Color navTitleColor;
  final Color navSelectedTitleColor;
  final Color appLogoColor;
  final String image;
  final String coverUrl;
  final String? heroTag;
  final String category;
  final List<String> projectAssets;
  final String portfolioDescription;
  final double? imageSize;
  final String title;
  final String subtitle;
  final String platform;
  final String? designer;
  final bool isPublic;
  final bool hasBeenReleased;
  final String gitHubUrl;
  final bool isOnPlayStore;
  final String playStoreUrl;
  final bool isLive;
  final String webUrl;
  final String? technologyUsed;
  final List<String> verifiedTechnologies;
  final List<String> features;
  final List<String> engineeringNotes;
  final ProjectCaseStudy? caseStudy;
  final List<String> screenshotCaptions;
}

class ProjectData extends StatelessWidget {
  const ProjectData({
    Key? key,
    required this.projectNumber,
    required this.title,
    required this.subtitle,
    required this.duration,
    this.curve = Curves.ease,
    this.projectNumberStyle,
    this.subtitleStyle,
    this.titleStyle,
    this.indicatorColor = AppColors.grey550,
    this.indicatorHeight = s1,
    this.indicatorWidth = s150,
    this.indicatorMargin,
    this.leadingMargin,
  }) : super(key: key);

  final String projectNumber;
  final String title;
  final String subtitle;
  final Color indicatorColor;
  final TextStyle? projectNumberStyle;
  final TextStyle? titleStyle;
  final TextStyle? subtitleStyle;
  final double indicatorWidth;
  final double indicatorHeight;
  final EdgeInsetsGeometry? indicatorMargin;
  final EdgeInsetsGeometry? leadingMargin;
  final Duration duration;
  final Curve curve;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: leadingMargin,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AnimatedContainer(
                width: indicatorWidth,
                height: indicatorHeight,
                margin: indicatorMargin,
                color: indicatorColor,
                duration: duration,
                curve: curve,
              ),
              horizontalSpaceTiny,
              Text(projectNumber, style: projectNumberStyle),
            ],
          ),
        ),
        horizontalSpaceMassive,
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: titleStyle),
            verticalSpaceMedium,
            Text(subtitle, style: subtitleStyle),
          ],
        ),
      ],
    );
  }
}

// For rendering on bigger devices eg. tablets, desktops etc.
const double startWidthOfButton = 54;
const double heightOfButton = startWidthOfButton;
const double targetWidthOfButton = 200;
const double startWidthOfButtonMd = 44;
const double heightOfButtonMd = startWidthOfButtonMd;
const double targetWidthOfButtonMd = 160;

// For rendering on mobile devices
const double startWidthOfButtonSm = 40;
const double targetWidthSm = 160;
const double heightOfButtonSm = startWidthOfButtonSm;

class ProjectItemLg extends StatefulWidget {
  const ProjectItemLg({
    super.key,
    required this.projectNumber,
    required this.title,
    required this.subtitle,
    required this.imageUrl,
    required this.containerColor,
    this.projectItemheight,
    this.subheight,
    this.coloredContainerHeight,
    this.coloredContainerWidth,
    this.buttonTitle = "View Project",
    this.backgroundOnHoverColor = AppColors.primaryColor,
    this.backgroundColor = AppColors.accentColor2,
    this.projectNumberStyle,
    this.subtitleStyle,
    this.titleStyle,
    this.duration = const Duration(milliseconds: 300),
    this.padding,
    this.onTap,
  });

  /// signifies the position of the project in the list
  final String projectNumber;

  /// text for the title of project (usually states the project name)
  final String title;

  /// text for the subtitle of project (usually describes the project or states the platform)
  final String subtitle;

  /// url or location for project image or cover
  final String imageUrl;

  /// text that shows on the button (defaults to view project)
  final String buttonTitle;

  /// style for the project number (signifies the position of the project in the list)
  final TextStyle? projectNumberStyle;

  /// style for the title
  final TextStyle? titleStyle;

  /// style for the subtitle
  final TextStyle? subtitleStyle;

  /// color of the container under the project item image. mostly contains the primary color used in the project
  final Color containerColor;

  /// initial background color of the project item
  final Color backgroundColor;

  /// background color of the project item when it is hovered on
  final Color backgroundOnHoverColor;
  final Duration duration;

  /// full height of the project item
  final double? projectItemheight;

  /// height of the portion that contains the title, subtitle and button
  final double? subheight;

  /// height of the colored container under the project image cover
  final double? coloredContainerWidth;

  /// width of the colored container under the project image cover
  final double? coloredContainerHeight;

  /// padding for the title & subtitle section of the project item
  final EdgeInsetsGeometry? padding;

  /// callback for when view project is tapped
  final GestureTapCallback? onTap;

  @override
  _ProjectItemLgState createState() => _ProjectItemLgState();
}

class _ProjectItemLgState extends State<ProjectItemLg>
    with SingleTickerProviderStateMixin {
  bool _isHovering = false;
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final projectItemWidth = context.screenWidth;
    final imageWidth = ResponsiveBuilder.getSize(
      context: context,
      mobileSize: projectItemWidth / 2.5,
      tabletSize: projectItemWidth / 3,
      desktopSize: projectItemWidth / 4,
    );
    _animation =
        Tween<double>(
          begin: ResponsiveBuilder.getSize(
            context: context,
            mobileSize: -imageWidth * 2.2,
            tabletSize: -imageWidth * 2.2,
            desktopSize: -imageWidth * 1.8,
          ),
          end: 0.0,
        ).animate(
          CurvedAnimation(parent: _controller, curve: Curves.fastOutSlowIn),
        );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _mouseEnter(bool hovering) {
    if (hovering) {
      setState(() {
        _isHovering = hovering;
        _controller.forward();
      });
    } else {
      setState(() {
        _isHovering = hovering;
        _controller.reverse();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // width of the project item - it takes the entire width of the device
    double projectItemWidth = context.screenWidth;
    // height of the overall project item - it defaults to 40% of the height of the device
    double projectItemHeight =
        widget.projectItemheight ?? context.screenHeight * 0.4;
    // it defaults to 75% of the height of the full [projectItemHeight]
    double subheight = widget.subheight ?? (3 / 4 * projectItemHeight);
    // defaults to 80% of the height of the [subheight]
    double containerHeight = widget.coloredContainerHeight ?? (subheight * 0.8);
    // defaults to 25% of the width of the screen on large screens
    double containerWidth =
        widget.coloredContainerWidth ??
        ResponsiveBuilder.getSize(
          context: context,
          mobileSize: context.screenWidth * 0.33,
          tabletSize: context.screenWidth * 0.35,
          desktopSize: context.screenWidth * 0.25,
        );
    // computes the position of the button, positions the button in the middle
    // of the container using subheight as it's height
    double positionOfButton = (subheight / 2) - startWidthOfButton;
    // computes the position of the colored container, positions the container in the middle
    // of the button
    double positionOfColoredContainer = positionOfButton + (heightOfButton / 2);
    // width of project cover - takes 1/3 of the width of the screen
    double imageWidth = ResponsiveBuilder.getSize(
      context: context,
      mobileSize: projectItemWidth / 2.5,
      tabletSize: projectItemWidth / 3,
      desktopSize: projectItemWidth / 4,
    );
    double buttonWidth = ResponsiveBuilder.getSize(
      context: context,
      mobileSize: startWidthOfButtonMd,
      tabletSize: startWidthOfButtonMd,
      desktopSize: startWidthOfButton,
    );
    double buttonTargetWidth = ResponsiveBuilder.getSize(
      context: context,
      mobileSize: targetWidthOfButtonMd,
      tabletSize: targetWidthOfButtonMd,
      desktopSize: targetWidthOfButton,
    );
    // textStyle for button for viewing project
    TextStyle? buttonStyle = context.bodyMedium.copyWith(
      color: AppColors.black,
      fontSize: ResponsiveBuilder.getSize(
        context: context,
        mobileSize: s14,
        tabletSize: s14,
        desktopSize: s16,
      ),
      fontWeight: FontWeight.w500,
    );
    // textStyle for the current number or position of project in the list
    TextStyle? defaultNumberStyle =
        widget.projectNumberStyle ??
        context.bodySmall.copyWith(
          fontSize: _isHovering ? s20 : s16,
          color: AppColors.grey550,
          fontWeight: _isHovering ? FontWeight.w400 : FontWeight.w300,
        );
    // textStyle for the title or name of the project
    TextStyle? defaultTitleStyle =
        widget.titleStyle ??
        context.bodySmall.copyWith(
          color: AppColors.black,
          fontSize: ResponsiveBuilder.getSize(
            context: context,
            mobileSize: s24,
            tabletSize: s36,
            desktopSize: s40,
          ),
        );
    // textStyle for the subtitle (describing project platform) of the project
    TextStyle? defaultSubtitleStyle =
        widget.subtitleStyle ??
        context.bodyMedium.copyWith(
          color: AppColors.grey700,
          fontSize: 13,
          fontWeight: FontWeight.w400,
          letterSpacing: 2.5,
          // fontWeight: FontWeight.w500,
        );
    return MouseRegion(
      onEnter: (e) => _mouseEnter(true),
      onExit: (e) => _mouseEnter(false),
      child: SizedBox(
        height: projectItemHeight,
        width: projectItemWidth,
        child: Stack(
          children: [
            Container(
              width: projectItemWidth,
              height: subheight,
              padding: widget.padding ?? EdgeInsets.only(top: subheight / 4),
              color: _isHovering
                  ? widget.backgroundOnHoverColor
                  : widget.backgroundColor,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  AnimatedOpacity(
                    opacity: _isHovering ? 1.0 : 0.5,
                    duration: widget.duration,
                    child: ProjectData(
                      duration: const Duration(milliseconds: 400),
                      projectNumber: widget.projectNumber,
                      indicatorWidth: _isHovering
                          ? context.screenWidth * 0.18
                          : context.screenWidth * 0.16,
                      leadingMargin: EdgeInsets.only(
                        top:
                            (defaultTitleStyle.fontSize! -
                                defaultNumberStyle.fontSize!) /
                            2.5,
                        // computes margin dynamically based on the title and defaultNumber Size
                        right: s8,
                      ),
                      indicatorMargin: EdgeInsets.only(
                        top: defaultNumberStyle.fontSize! / 2.5,
                        right: s8,
                      ),
                      title: widget.title,
                      subtitle: widget.subtitle,
                      subtitleStyle: defaultSubtitleStyle,
                      titleStyle: defaultTitleStyle,
                      projectNumberStyle: defaultNumberStyle,
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              top: positionOfColoredContainer,
              right: context.screenWidth * 0.1,
              child: AnimatedContainer(
                width: _isHovering ? containerWidth : 0,
                color: widget.containerColor,
                duration: const Duration(milliseconds: 450),
                height: containerHeight,
                curve: Curves.fastOutSlowIn,
              ),
            ),
            Positioned(
              right: 0,
              child: AnimatedBuilder(
                animation: _animation,
                child: Image.asset(
                  widget.imageUrl,
                  width: imageWidth,
                  height: containerHeight,
                  fit: BoxFit.cover,
                ),
                builder: (context, child) => Transform(
                  origin: Offset(_animation.value, 0),
                  transform: Matrix4.identity()
                    ..setEntry(3, 2, 0.0095)
                    ..rotateY(0.075),
                  child: child,
                ),
              ),
            ),
            Positioned(
              top: positionOfButton, //places button
              right: context.screenWidth * 0.1,
              child: AnimatedBubbleButton(
                startWidth: buttonWidth,
                hovering: _isHovering,
                controller: _controller,
                duration: widget.duration,
                controlsOwnAnimation: false,
                height: buttonWidth,
                targetWidth: buttonTargetWidth,
                startBorderRadius: const BorderRadius.all(
                  Radius.circular(100.0),
                ),
                title: "VIEW PROJECT",
                color: AppColors.grey100,
                titleStyle: buttonStyle,
                imageColor: AppColors.black,
                onTap: widget.onTap,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ProjectItemSm extends StatefulWidget {
  const ProjectItemSm({
    super.key,
    required this.projectNumber,
    required this.title,
    required this.subtitle,
    required this.imageUrl,
    required this.containerColor,
    this.buttonTitle = "View Project",
    this.projectNumberStyle,
    this.subtitleStyle,
    this.titleStyle,
    this.coloredContainerHeight,
    this.coloredContainerWidth,
    this.imageWidth,
    this.imageHeight,
    this.duration = const Duration(milliseconds: 350),
    this.onTap,
  });

  final String projectNumber;
  final String title;
  final String subtitle;
  final String imageUrl;
  final String buttonTitle;
  final TextStyle? projectNumberStyle;
  final TextStyle? titleStyle;
  final TextStyle? subtitleStyle;
  final Color containerColor;
  final Duration duration;
  final double? imageWidth;
  final double? imageHeight;
  final double? coloredContainerWidth;
  final double? coloredContainerHeight;

  /// callback for when view project is tapped
  final GestureTapCallback? onTap;

  @override
  _ProjectItemSmState createState() => _ProjectItemSmState();
}

class _ProjectItemSmState extends State<ProjectItemSm>
    with SingleTickerProviderStateMixin {
  bool _isHovering = false;
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _mouseEnter(bool hovering) {
    if (hovering) {
      setState(() {
        _isHovering = hovering;
        _controller.forward();
      });
    } else {
      setState(() {
        _isHovering = hovering;
        _controller.reverse();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // takes full width of screen
    double projectItemWidth = context.screenWidth;
    // takes 40% of the height of the device
    double heightOfProjectImageCover =
        widget.imageHeight ?? context.screenHeight * 0.3;
    // takes 90% of the width of the device
    double widthOfProjectImageCover =
        widget.imageWidth ?? context.screenWidth * 0.9;
    // takes 30% of the height of the device
    double heightOfColoredContainer =
        widget.coloredContainerHeight ?? context.screenHeight * 0.3;
    // takes 80% of the width of the device
    double widthOfColoredContainer =
        widget.coloredContainerWidth ?? context.screenWidth * 0.8;
    // this positions the colored container at the middle of the cover image.
    double positionOfColoredContainer = heightOfProjectImageCover / 2;
    // textStyle for button for viewing project
    TextStyle? buttonStyle = context.bodyLarge.copyWith(
      color: AppColors.black,
      fontSize: s14,
      fontWeight: FontWeight.w500,
    );
    // textStyle for the current number or position of project in the list
    TextStyle? defaultNumberStyle =
        widget.projectNumberStyle ??
        context.bodySmall.copyWith(
          fontSize: _isHovering ? s18 : s16,
          color: AppColors.grey550,
          fontWeight: _isHovering ? FontWeight.w400 : FontWeight.w300,
        );
    // textStyle for the title or name of the project
    TextStyle? defaultTitleStyle =
        widget.titleStyle ??
        context.bodySmall.copyWith(color: AppColors.black, fontSize: 26);
    // textStyle for the subtitle (describing project platform) of the project
    TextStyle? defaultSubtitleStyle =
        widget.subtitleStyle ??
        context.bodyLarge.copyWith(
          color: AppColors.grey700,
          fontSize: 12,
          fontWeight: FontWeight.w400,
          letterSpacing: 2.5,
        );

    return MouseRegion(
      onEnter: (e) => _mouseEnter(true),
      onExit: (e) => _mouseEnter(false),
      child: SizedBox(
        width: projectItemWidth,
        child: Column(
          children: [
            SizedBox(
              height:
                  heightOfProjectImageCover +
                  (heightOfColoredContainer - positionOfColoredContainer),
              child: Stack(
                children: [
                  Positioned(
                    top: positionOfColoredContainer,
                    child: Container(
                      width: widthOfColoredContainer,
                      color: widget.containerColor,
                      height: heightOfColoredContainer,
                    ),
                  ),
                  Positioned(
                    right: 0,
                    child: Transform(
                      transform: Matrix4.identity()
                        ..setEntry(3, 2, 0.0095)
                        ..rotateY(0.085),
                      child: Image.asset(
                        widget.imageUrl,
                        width: widthOfProjectImageCover,
                        height: heightOfProjectImageCover,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            verticalSpaceSmall,
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                ProjectData(
                  duration: widget.duration,
                  projectNumber: widget.projectNumber,
                  indicatorWidth: context.screenWidth * 0.12,
                  leadingMargin: EdgeInsets.only(
                    top:
                        (defaultTitleStyle.fontSize! -
                            defaultNumberStyle.fontSize!) /
                        2.5,
                    right: s8,
                  ),
                  indicatorMargin: EdgeInsets.only(
                    top: defaultNumberStyle.fontSize! / 2.5,
                    right: s8,
                  ),
                  title: widget.title,
                  subtitle: widget.subtitle,
                  subtitleStyle: defaultSubtitleStyle,
                  titleStyle: defaultTitleStyle,
                  projectNumberStyle: defaultNumberStyle,
                ),
              ],
            ),
            verticalSpaceMedium,
            Container(
              margin: const EdgeInsets.only(right: 30),
              child: Align(
                alignment: Alignment.centerRight,
                child: AnimatedBubbleButton(
                  startWidth: startWidthOfButtonSm,
                  hovering: _isHovering,
                  controller: _controller,
                  duration: widget.duration,
                  height: startWidthOfButtonSm,
                  targetWidth: targetWidthSm,
                  controlsOwnAnimation: false,
                  startBorderRadius: const BorderRadius.all(
                    Radius.circular(100.0),
                  ),
                  title: "VIEW PROJECT",
                  color: AppColors.grey100,
                  titleStyle: buttonStyle,
                  imageColor: AppColors.black,
                  onTap: widget.onTap,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
