import 'package:flutter/material.dart';
import '../app/configs/colors.dart';
import 'animated_slide_box.dart';
import 'animated_text_slide_box_transition.dart';

/// Shared by the original full-height Projects/Experience title screens.
class AnimatedPageTitle extends StatefulWidget {
  const AnimatedPageTitle({super.key, required this.title});

  final String title;

  @override
  State<AnimatedPageTitle> createState() => _AnimatedPageTitleState();
}

class _AnimatedPageTitleState extends State<AnimatedPageTitle>
    with TickerProviderStateMixin {
  late final _titleController = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1400),
  )..forward();
  late final _stickController = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2200),
  )..forward();

  @override
  void dispose() {
    _titleController.dispose();
    _stickController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return Container(
      constraints: BoxConstraints(minHeight: size.height.clamp(480, 860)),
      padding: EdgeInsets.fromLTRB(24, 160, 24, size.height < 600 ? 50 : 90),
      child: Column(
        children: [
          const SizedBox(height: 60),
          AnimatedTextSlideBoxTransition(
            controller: _titleController,
            text: widget.title,
            coverColor: AppColors.kPrimary,
            textAlign: TextAlign.center,
            textStyle: TextStyle(
              fontFamily: 'CascadiaCode',
              fontSize: size.width < 768 ? 32 : (size.width < 1100 ? 48 : 70),
              fontWeight: FontWeight.w600,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 70),
          if (!MediaQuery.disableAnimationsOf(context))
            AnimatedSlideBox(
              controller: _stickController,
              isVertical: true,
              height: 130,
              width: 6,
              coverColor: AppColors.kPrimary,
            ),
        ],
      ),
    );
  }
}
