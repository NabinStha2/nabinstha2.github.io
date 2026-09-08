import 'package:flutter/material.dart';

class ProjectScrollIcons extends StatelessWidget {
  const ProjectScrollIcons({
    super.key,
    required this.scrollController,
    required this.cardWidth,
  });

  final ScrollController scrollController;
  final double cardWidth;

  void _move(double direction) {
    if (!scrollController.hasClients) return;
    final position = scrollController.position;
    scrollController.animateTo(
      (position.pixels + cardWidth * direction)
          .clamp(position.minScrollExtent, position.maxScrollExtent),
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            tooltip: 'Previous projects',
            onPressed: () => _move(-1),
            icon: const Icon(Icons.arrow_back),
          ),
          const SizedBox(width: 36),
          IconButton(
            tooltip: 'Next projects',
            onPressed: () => _move(1),
            icon: const Icon(Icons.arrow_forward),
          ),
        ],
      ),
    );
  }
}
