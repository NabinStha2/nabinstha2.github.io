import 'package:flutter/material.dart';

/// The original black-box text reveal, sized by Flutter's text layout so it
/// also reflows when the window or accessibility text scale changes.
class AnimatedTextSlideBoxTransition extends StatelessWidget {
  const AnimatedTextSlideBoxTransition({
    super.key,
    required this.controller,
    required this.text,
    required this.textStyle,
    this.width = double.infinity,
    this.widthFactor = 1,
    this.heightFactor = 1,
    this.maxLines,
    this.textAlign,
    this.boxColor = Colors.black,
    this.coverColor = Colors.transparent,
  });

  final AnimationController controller;
  final String text;
  final TextStyle? textStyle;
  final TextAlign? textAlign;
  final double width;
  final double widthFactor;
  final double heightFactor;
  final int? maxLines;
  final Color boxColor;
  final Color coverColor;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: width),
      child: AnimatedBuilder(
        animation: controller,
        builder: (context, child) {
          final value =
              MediaQuery.disableAnimationsOf(context) ? 1.0 : controller.value;
          final reveal = const Interval(0.2, 0.85, curve: Curves.easeOutCubic)
              .transform(value);
          final grow = const Interval(0, 0.2, curve: Curves.fastOutSlowIn)
              .transform(value);
          final clear = const Interval(0.2, 0.55, curve: Curves.fastOutSlowIn)
              .transform(value);
          return ClipRect(
            child: Stack(
              children: [
                Opacity(
                  opacity: reveal,
                  child: FractionalTranslation(
                    translation: Offset(0, 1 - reveal),
                    child: child,
                  ),
                ),
                if (value < 0.55)
                  Positioned.fill(
                    child: IgnorePointer(
                      child: LayoutBuilder(
                        builder: (context, constraints) => Stack(
                          children: [
                            Positioned(
                              left: constraints.maxWidth * clear,
                              width: constraints.maxWidth *
                                  (grow - clear).clamp(0.0, 1.0),
                              top: 0,
                              bottom: 0,
                              child: ColoredBox(color: boxColor),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
        child: Align(
          alignment: textAlign == TextAlign.center
              ? Alignment.center
              : Alignment.centerLeft,
          widthFactor: widthFactor,
          heightFactor: heightFactor,
          child: Text(
            text,
            style: textStyle,
            textAlign: textAlign,
            maxLines: maxLines,
          ),
        ),
      ),
    );
  }
}
