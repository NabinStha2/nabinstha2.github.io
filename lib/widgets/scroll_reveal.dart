import 'package:flutter/material.dart';
import '../app/configs/motion.dart';
import 'package:visibility_detector/visibility_detector.dart';

/// Starts a finite reveal when content enters the viewport.
class ScrollReveal extends StatefulWidget {
  const ScrollReveal({super.key, required this.builder});

  final Widget Function(BuildContext, AnimationController) builder;

  @override
  State<ScrollReveal> createState() => _ScrollRevealState();
}

class _ScrollRevealState extends State<ScrollReveal>
    with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(
    vsync: this,
    duration: PortfolioMotion.reveal,
  );
  final _visibilityKey = UniqueKey();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) _controller.value = 1;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: _visibilityKey,
      onVisibilityChanged: (info) {
        if (mounted && info.visibleFraction > 0 && _controller.value == 0) {
          _controller.forward();
        }
      },
      child: widget.builder(context, _controller),
    );
  }
}
