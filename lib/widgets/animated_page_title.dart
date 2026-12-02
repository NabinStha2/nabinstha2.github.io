import 'package:material_ui/material_ui.dart';

import '../app/configs/colors.dart';
import '../app/configs/motion.dart';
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
    duration: PortfolioMotion.reveal,
  )..forward();
  late final _stickController = AnimationController(
    vsync: this,
    duration: PortfolioMotion.decoration,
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
      constraints: const BoxConstraints(minHeight: 300),
      padding: EdgeInsets.fromLTRB(24, size.width < 768 ? 124 : 144, 24, 32),
      child: Column(
        children: [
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
          const SizedBox(height: 28),
          if (!MediaQuery.disableAnimationsOf(context))
            AnimatedSlideBox(
              controller: _stickController,
              isVertical: true,
              height: 54,
              width: 4,
              coverColor: AppColors.kPrimary,
            ),
        ],
      ),
    );
  }
}
