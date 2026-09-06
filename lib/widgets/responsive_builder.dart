import 'package:flutter/material.dart';

class ResponsiveBuilder extends StatelessWidget {
  const ResponsiveBuilder({
    required this.mobileBuilder,
    this.tabletBuilder,
    this.desktopBuilder,
    super.key,
  });

  final Widget Function(
    BuildContext context,
    BoxConstraints constraints,
  ) mobileBuilder;
  final Widget Function(
    BuildContext context,
    BoxConstraints constraints,
  )? tabletBuilder;
  final Widget Function(
    BuildContext context,
    BoxConstraints constraints,
  )? desktopBuilder;

  static bool isMobile(BuildContext context) =>
      MediaQuery.sizeOf(context).width < 768;

  static bool isTablet(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= 768 &&
      MediaQuery.sizeOf(context).width < 1024;

  static bool isDesktop(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= 1024;

  static bool isPortait(BuildContext context) =>
      Orientation.portrait == MediaQuery.of(context).orientation;

  static const double kMobilePhonePadding = 16.0;
  static const double kTabLetterSpacing = 0.2;
  static const double kTabletPhonePadding = 50.0;

  // static bool get isMobile => kWidth < 600;
  // static bool get isTablet => kWidth >= 600;

  static responsiveMargin({
    required BuildContext context,
    double mblLeft = kMobilePhonePadding,
    double mblRight = kMobilePhonePadding,
    double mblBottom = 0,
    double mblTop = 0,
    double tabTop = 0,
    double tabLeft = kTabletPhonePadding,
    double tabRight = kTabletPhonePadding,
    double tabBottom = 0,
  }) {
    return EdgeInsets.only(
        left: isMobile(context) ? mblLeft : tabLeft,
        top: isMobile(context) ? mblTop : tabTop,
        right: isMobile(context) ? mblRight : tabRight,
        bottom: isMobile(context) ? mblBottom : tabBottom);
  }

  static responsivePadding({
    required BuildContext context,
    double mblLeft = kMobilePhonePadding,
    double mblRight = kMobilePhonePadding,
    double mblBottom = 0,
    double mblTop = 0,
    double tabTop = 0,
    double tabLeft = kTabletPhonePadding,
    double tabRight = kTabletPhonePadding,
    double tabBottom = 0,
  }) {
    return EdgeInsets.only(
        left: isMobile(context) ? mblLeft : tabLeft,
        top: isMobile(context) ? mblTop : tabTop,
        right: isMobile(context) ? mblRight : tabRight,
        bottom: isMobile(context) ? mblBottom : tabBottom);
  }

  static dynamic getSize(
      {required BuildContext context,
      dynamic mobileSize,
      dynamic tabletSize,
      dynamic desktopSize}) {
    if (isDesktop(context)) {
      return desktopSize ?? tabletSize ?? mobileSize;
    }
    if (isTablet(context)) {
      return tabletSize ?? mobileSize;
    }
    return mobileSize;
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // consolelog(constraints.maxWidth);
        // consolelog(appWidth(context));
        if (desktopBuilder != null && isDesktop(context)) {
          return desktopBuilder!(context, constraints);
        }
        if (tabletBuilder != null && isTablet(context)) {
          return tabletBuilder!(context, constraints);
        } else {
          return mobileBuilder(context, constraints);
        }
      },
    );
  }
}
