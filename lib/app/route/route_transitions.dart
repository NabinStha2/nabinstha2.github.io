import 'package:flutter/material.dart';

import '../configs/motion.dart';
import '../../utils/motion_preferences.dart';

enum SlidePosition { left, right, bottom, top }

class SlideRouteTransition extends PageRouteBuilder {
  final Widget enterWidget;
  final SlidePosition position;
  SlideRouteTransition({
    required this.enterWidget,
    this.position = SlidePosition.top,
    super.settings,
  }) : super(
            transitionDuration: MotionPreferences.platformDisablesAnimations
                ? Duration.zero
                : PortfolioMotion.navigation,
            reverseTransitionDuration:
                MotionPreferences.platformDisablesAnimations
                    ? Duration.zero
                    : PortfolioMotion.navigation,
            pageBuilder: (BuildContext context, Animation<double> animation,
                Animation<double> secondaryAnimation) {
              return enterWidget;
            },
            transitionsBuilder: (BuildContext context,
                Animation<double> animation,
                Animation<double> secondaryAnimation,
                Widget child) {
              if (MediaQuery.disableAnimationsOf(context)) return child;
              Offset offset = Offset.zero;
              final distance =
                  MediaQuery.sizeOf(context).width < 768 ? 0.08 : 1.0;
              if (position == SlidePosition.top) {
                offset = Offset(0.0, -distance);
              } else if (position == SlidePosition.bottom) {
                offset = Offset(0.0, distance);
              } else if (position == SlidePosition.left) {
                offset = Offset(-distance, 0.0);
              } else {
                offset = Offset(distance, 0.0);
              }
              return SlideTransition(
                position: Tween<Offset>(
                  begin: offset,
                  end: Offset.zero,
                ).animate(
                  CurvedAnimation(
                    parent: animation,
                    curve: Curves.easeInOut,
                  ),
                ),
                child: SlideTransition(
                    position: Tween<Offset>(
                      begin: Offset.zero,
                      end: offset,
                    ).animate(
                      CurvedAnimation(
                        parent: secondaryAnimation,
                        curve: Curves.easeInOut,
                      ),
                    ),
                    child: child),
              );
            });
}
