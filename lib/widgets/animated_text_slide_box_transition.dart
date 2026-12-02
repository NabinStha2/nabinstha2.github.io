import 'package:material_ui/material_ui.dart';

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
          final value = MediaQuery.disableAnimationsOf(context)
              ? 1.0
              : controller.value;
          // Once revealed, ordinary text needs no opacity, clip or transform.
          if (value == 1) return child!;
          final reveal = const Interval(
            0.2,
            0.85,
            curve: Curves.easeOutCubic,
          ).transform(value);
          final grow = const Interval(
            0,
            0.2,
            curve: Curves.fastOutSlowIn,
          ).transform(value);
          final clear = const Interval(
            0.2,
            0.55,
            curve: Curves.fastOutSlowIn,
          ).transform(value);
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
                      child: ClipRect(
                        clipper: _RevealBoxClipper(grow: grow, clear: clear),
                        child: ColoredBox(color: boxColor),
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

/// Move the wipe's painted edge without changing its layout every frame.
class _RevealBoxClipper extends CustomClipper<Rect> {
  const _RevealBoxClipper({required this.grow, required this.clear});

  final double grow;
  final double clear;

  @override
  Rect getClip(Size size) => Rect.fromLTWH(
    size.width * clear,
    0,
    size.width * (grow - clear).clamp(0.0, 1.0),
    size.height,
  );

  @override
  bool shouldReclip(_RevealBoxClipper oldClipper) =>
      grow != oldClipper.grow || clear != oldClipper.clear;
}
