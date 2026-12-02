import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import '../../../app/configs/motion.dart';

/// Arrow keys work while the controls have focus, without stealing keys from
/// the project selector. Buttons become disabled at the gallery boundaries.
class ProjectScrollIcons extends StatefulWidget {
  const ProjectScrollIcons({
    super.key,
    required this.scrollController,
    required this.cardWidth,
  });

  final ScrollController scrollController;
  final double cardWidth;

  @override
  State<ProjectScrollIcons> createState() => _ProjectScrollIconsState();
}

class _ProjectScrollIconsState extends State<ProjectScrollIcons> {
  bool _canGoBack = false;
  bool _canGoForward = false;

  @override
  void initState() {
    super.initState();
    widget.scrollController.addListener(_updateBounds);
    _scheduleUpdate();
  }

  @override
  void didUpdateWidget(covariant ProjectScrollIcons oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.scrollController != widget.scrollController) {
      oldWidget.scrollController.removeListener(_updateBounds);
      widget.scrollController.addListener(_updateBounds);
    }
    _scheduleUpdate();
  }

  void _scheduleUpdate() =>
      WidgetsBinding.instance.addPostFrameCallback((_) => _updateBounds());

  void _updateBounds() {
    if (!mounted || !widget.scrollController.hasClients) return;
    final position = widget.scrollController.position;
    if (!position.hasContentDimensions) return;
    final back = position.pixels > position.minScrollExtent + 1;
    final forward = position.pixels < position.maxScrollExtent - 1;
    if (back == _canGoBack && forward == _canGoForward) return;
    setState(() {
      _canGoBack = back;
      _canGoForward = forward;
    });
  }

  void _move(double direction) {
    if (!widget.scrollController.hasClients) return;
    final position = widget.scrollController.position;
    final target = (position.pixels + widget.cardWidth * direction).clamp(
      position.minScrollExtent,
      position.maxScrollExtent,
    );
    if (MediaQuery.disableAnimationsOf(context)) {
      widget.scrollController.jumpTo(target);
    } else {
      widget.scrollController.animateTo(
        target,
        duration: PortfolioMotion.navigation,
        curve: Curves.easeOutCubic,
      );
    }
  }

  @override
  void dispose() {
    widget.scrollController.removeListener(_updateBounds);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CallbackShortcuts(
      bindings: {
        const SingleActivator(LogicalKeyboardKey.arrowLeft): () => _move(-1),
        const SingleActivator(LogicalKeyboardKey.arrowRight): () => _move(1),
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              tooltip: 'Previous projects',
              onPressed: _canGoBack ? () => _move(-1) : null,
              icon: const Icon(Icons.arrow_back),
            ),
            const SizedBox(width: 36),
            IconButton(
              tooltip: 'Next projects',
              onPressed: _canGoForward ? () => _move(1) : null,
              icon: const Icon(Icons.arrow_forward),
            ),
          ],
        ),
      ),
    );
  }
}
