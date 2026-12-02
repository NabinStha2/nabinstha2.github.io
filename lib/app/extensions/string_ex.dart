import 'package:material_ui/material_ui.dart';

extension StringEx on String {
  Size textSize({
    required TextStyle? style,
    int maxLines = 1,
    double maxWidth = double.infinity,
  }) {
    final TextPainter textPainter = TextPainter(
      text: TextSpan(text: this, style: style),
      maxLines: maxLines,
      textDirection: TextDirection.ltr,
    )..layout(minWidth: 0, maxWidth: maxWidth);
    final size = textPainter.size;
    textPainter.dispose();
    return size;
  }

  String prefixZero() {
    return '0$this';
  }

  String prefixHash() {
    return """#   $this""";
  }

  String prefixDash() {
    return """-   $this""";
  }

  String prefixLink() {
    return """🔗   $this""";
  }

  String prefixSlash() {
    return """/   $this""";
  }

  String addDoubleQuote() {
    return "“$this”";
  }
}
