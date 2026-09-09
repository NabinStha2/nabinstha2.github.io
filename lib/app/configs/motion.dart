import 'package:flutter/widgets.dart';

/// Shared timing for the existing slide, wipe, and hover effects.
abstract final class PortfolioMotion {
  static const navigation = Duration(milliseconds: 300);
  static const menu = Duration(milliseconds: 240);
  static const hover = Duration(milliseconds: 180);
  static const reveal = Duration(milliseconds: 550);
  static const decoration = Duration(milliseconds: 650);

  static Duration scroll(BuildContext context) =>
      MediaQuery.disableAnimationsOf(context) ? Duration.zero : navigation;
}
