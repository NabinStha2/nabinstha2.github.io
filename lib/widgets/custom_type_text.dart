import 'dart:async';

import 'package:material_ui/material_ui.dart';

class CustomTypeText extends StatefulWidget {
  const CustomTypeText(
    this.text, {
    super.key,
    required this.duration,
    this.onType,
    this.style,
    this.strutStyle,
    this.textAlign,
    this.textDirection,
    this.locale,
    this.softWrap,
    this.overflow,
    this.textScalar,
    this.maxLines,
    this.semanticsLabel,
    this.textWidthBasis,
    this.textHeightBehavior,
  });

  final String text;

  /// Every character type callback.
  final Function(double progress)? onType;

  /// Total typing duration.
  ///
  /// Depending on the length of the `text`, the `duration` argument will be divided
  /// to calculate each character's unit time. If you use Duration.zero it will be
  /// 1 microseconds per character.
  final Duration duration;

  final TextStyle? style;
  final StrutStyle? strutStyle;
  final TextAlign? textAlign;
  final TextDirection? textDirection;
  final Locale? locale;
  final bool? softWrap;
  final TextOverflow? overflow;
  final TextScaler? textScalar;
  final int? maxLines;
  final String? semanticsLabel;
  final TextWidthBasis? textWidthBasis;
  final TextHeightBehavior? textHeightBehavior;

  @override
  CustomTypeTextState createState() => CustomTypeTextState();
}

class CustomTypeTextState extends State<CustomTypeText> {
  String typedText = "";
  Timer? timer;
  int currentIdx = 0;

  @override
  void initState() {
    restartTimer();
    super.initState();
  }

  void restartTimer() {
    timer?.cancel();
    timer = Timer.periodic(
      Duration(
        microseconds:
            widget.duration.inMicroseconds ~/ widget.text.codeUnits.length + 1,
      ),
      (timer) {
        final typeTextLength = typedText.codeUnits.length;
        final widgetTextLength = widget.text.codeUnits.length;
        if (typeTextLength == widgetTextLength ||
            currentIdx >= widgetTextLength) {
          timer.cancel();
          widget.onType?.call(1.0);
          return;
        }
        widget.onType?.call(typeTextLength / widgetTextLength);
        setState(() {
          typedText += String.fromCharCode(widget.text.codeUnitAt(currentIdx));
          currentIdx++;
        });
      },
    );
  }

  @override
  void didUpdateWidget(CustomTypeText oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.duration != widget.duration ||
        oldWidget.text != widget.text) {
      currentIdx = 0;
      typedText = "";
      setState(() {});
      restartTimer();
    }
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Text(
      typedText,
      style: widget.style,
      strutStyle: widget.strutStyle,
      textAlign: widget.textAlign,
      textDirection: widget.textDirection,
      locale: widget.locale,
      softWrap: widget.softWrap,
      overflow: widget.overflow,
      textScaler: widget.textScalar,
      maxLines: widget.maxLines,
      semanticsLabel: widget.semanticsLabel,
      textWidthBasis: widget.textWidthBasis,
      textHeightBehavior: widget.textHeightBehavior,
    );
  }
}
