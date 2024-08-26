part of 'project_details_screen.dart';

List<String> titles = [
  StringConst.PLATFORM,
  StringConst.TECHNOLOGY_USED,
];

class Aboutproject extends StatefulWidget {
  const Aboutproject({
    Key? key,
    required this.controller,
    required this.projectDataController,
    required this.projectData,
    required this.width,
  }) : super(key: key);

  final AnimationController controller;
  final AnimationController projectDataController;
  final ProjectItemData projectData;
  final double width;

  @override
  _AboutprojectState createState() => _AboutprojectState();
}

class _AboutprojectState extends State<Aboutproject> {
  @override
  void initState() {
    super.initState();

    widget.controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        widget.projectDataController.forward();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    double googlePlayButtonWidth = 150;
    double targetWidth = ResponsiveBuilder.getSize(
      context: context,
      mobileSize: 118,
      tabletSize: 150,
      desktopSize: 150,
    );
    double initialWidth = ResponsiveBuilder.getSize(
      context: context,
      mobileSize: 36,
      tabletSize: 50,
      desktopSize: 50,
    );
    TextTheme textTheme = Theme.of(context).textTheme;
    TextStyle? bodyTextStyle = textTheme.bodyMedium?.copyWith(
      fontSize: s18,
      color: AppColors.grey750,
      fontWeight: FontWeight.w400,
      height: 2.0,
    );
    double projectDataWidth = ResponsiveBuilder.getSize(
      context: context,
      mobileSize: widget.width,
      tabletSize: widget.width * 0.75,
      desktopSize: widget.width * 0.55,
    );
    double projectDataSpacing = ResponsiveBuilder.getSize(
      context: context,
      mobileSize: widget.width * 0.1,
      tabletSize: 36,
      desktopSize: 48,
    );
    double widthOfProjectItem = (projectDataWidth - (projectDataSpacing)) / 2;
    BorderRadiusGeometry borderRadius = const BorderRadius.all(
      Radius.circular(100.0),
    );
    TextStyle? buttonStyle = textTheme.bodyMedium?.copyWith(
      color: AppColors.black,
      fontSize: ResponsiveBuilder.getSize(
        context: context,
        mobileSize: s14,
        tabletSize: s16,
        desktopSize: s16,
      ),
      fontWeight: FontWeight.w500,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AnimatedTextSlideBoxTransition(
          controller: widget.controller,
          text: StringConst.ABOUT_PROJECT,
          coverColor: AppColors.white,
          textStyle: textTheme.bodyLarge?.copyWith(
            fontSize: s48,
          ),
        ),
        verticalSpaceMassive,
        AnimatedPositionedText(
          controller: CurvedAnimation(
            parent: widget.controller,
            curve: const Interval(0.6, 1.0, curve: Curves.fastOutSlowIn),
          ),
          width: widget.width * 0.7,
          maxLines: 10,
          text: widget.projectData.portfolioDescription,
          textStyle: bodyTextStyle,
        ),
        verticalSpaceMedium,
        SizedBox(
          width: projectDataWidth,
          child: Wrap(
            spacing: projectDataSpacing,
            runSpacing: ResponsiveBuilder.getSize(
                context: context, mobileSize: 30, desktopSize: 40),
            children: [
              ProjectData(
                controller: widget.projectDataController,
                width: widthOfProjectItem,
                title: StringConst.PLATFORM,
                subtitle: widget.projectData.platform,
              ),
              ProjectData(
                controller: widget.projectDataController,
                width: widthOfProjectItem,
                title: StringConst.CATEGORY,
                subtitle: widget.projectData.category,
              ),
              ProjectData(
                controller: widget.projectDataController,
                width: widthOfProjectItem,
                title: StringConst.AUTHOR,
                subtitle: StringConst.DEV_NAME,
              ),
            ],
          ),
        ),
        widget.projectData.designer != null
            ? verticalSpaceMassive
            : verticalSpaceTiny,
        widget.projectData.designer != null
            ? ProjectData(
                controller: widget.projectDataController,
                title: StringConst.DESIGNER,
                subtitle: widget.projectData.designer!,
              )
            : const SizedBox.shrink(),
        widget.projectData.technologyUsed != null
            ? verticalSpaceMassive
            : const SizedBox.shrink(),
        widget.projectData.technologyUsed != null
            ? ProjectData(
                controller: widget.projectDataController,
                title: StringConst.TECHNOLOGY_USED,
                subtitle: widget.projectData.technologyUsed!,
              )
            : const SizedBox.shrink(),
        verticalSpaceMassive,
        Row(
          children: [
            widget.projectData.isLive
                ? AnimatedPositionedWidget(
                    controller: CurvedAnimation(
                      parent: widget.projectDataController,
                      curve:
                          const Interval(0.6, 1.0, curve: Curves.fastOutSlowIn),
                    ),
                    width: targetWidth,
                    height: initialWidth,
                    child: AnimatedBubbleButton(
                      title: StringConst.LAUNCH_APP,
                      color: AppColors.grey100,
                      imageColor: AppColors.black,
                      startBorderRadius: borderRadius,
                      startWidth: initialWidth,
                      height: initialWidth,
                      targetWidth: targetWidth,
                      titleStyle: buttonStyle,
                      onTap: () {
                        launchUrlString(widget.projectData.webUrl);
                      },
                      startOffset: const Offset(0, 0),
                      targetOffset: const Offset(0.1, 0),
                    ),
                  )
                : const SizedBox.shrink(),
            widget.projectData.isLive
                ? const Spacer()
                : const SizedBox.shrink(),
            widget.projectData.isPublic
                ? AnimatedPositionedWidget(
                    controller: CurvedAnimation(
                      parent: widget.projectDataController,
                      curve:
                          const Interval(0.6, 1.0, curve: Curves.fastOutSlowIn),
                    ),
                    width: targetWidth,
                    height: initialWidth,
                    child: AnimatedBubbleButton(
                      title: StringConst.SOURCE_CODE,
                      color: AppColors.grey100,
                      imageColor: AppColors.black,
                      startBorderRadius: borderRadius,
                      startWidth: initialWidth,
                      height: initialWidth,
                      targetWidth: targetWidth,
                      titleStyle: buttonStyle,
                      startOffset: const Offset(0, 0),
                      targetOffset: const Offset(0.1, 0),
                      onTap: () {
                        launchUrlString(widget.projectData.gitHubUrl);
                      },
                    ),
                  )
                : const SizedBox.shrink(),
            widget.projectData.isPublic
                ? const Spacer()
                : const SizedBox.shrink(),
          ],
        ),
        widget.projectData.isPublic || widget.projectData.isLive
            ? verticalSpaceMassive
            : const SizedBox.shrink(),
        widget.projectData.isOnPlayStore
            ? InkWell(
                onTap: () {
                  launchUrlString(widget.projectData.playStoreUrl);
                },
                child: AnimatedPositionedWidget(
                  controller: CurvedAnimation(
                    parent: widget.projectDataController,
                    curve:
                        const Interval(0.6, 1.0, curve: Curves.fastOutSlowIn),
                  ),
                  width: googlePlayButtonWidth,
                  height: 50,
                  child: Image.asset(
                    ImagePath.GOOGLE_PLAY,
                    width: googlePlayButtonWidth,
                    // fit: BoxFit.fitHeight,
                  ),
                ),
              )
            : const SizedBox.shrink(),
      ],
    );
  }
}

class ProjectData extends StatelessWidget {
  const ProjectData({
    Key? key,
    required this.title,
    required this.subtitle,
    required this.controller,
    this.width = double.infinity,
    this.titleStyle,
    this.subtitleStyle,
  }) : super(key: key);

  final String title;
  final String subtitle;
  final double width;
  final AnimationController controller;
  final TextStyle? titleStyle;
  final TextStyle? subtitleStyle;

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;

    TextStyle? defaultTitleStyle = textTheme.bodySmall?.copyWith(
      color: AppColors.black,
      fontSize: 17,
    );
    TextStyle? defaultSubtitleStyle = textTheme.bodyMedium?.copyWith(
      fontSize: 15,
    );

    return Container(
      width: width,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedTextSlideBoxTransition(
            width: width,
            maxLines: 2,
            coverColor: AppColors.white,
            controller: controller,
            text: title,
            textStyle: titleStyle ?? defaultTitleStyle,
          ),
          verticalSpaceMedium,
          AnimatedPositionedText(
            width: width,
            maxLines: 2,
            controller: CurvedAnimation(
              parent: controller,
              curve: const Interval(0.6, 1.0, curve: Curves.fastOutSlowIn),
            ),
            text: subtitle,
            textStyle: subtitleStyle ?? defaultSubtitleStyle,
          ),
        ],
      ),
    );
  }
}
