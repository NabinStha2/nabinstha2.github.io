import 'package:material_ui/material_ui.dart';

import '../app/configs/colors.dart';

class MenuButton extends StatelessWidget {
  const MenuButton({
    super.key,
    required this.onPressed,
    this.hasMenuTapped = false,
    required this.menuButtonController,
  });

  final VoidCallback onPressed;
  final bool hasMenuTapped;
  final AnimationController menuButtonController;

  @override
  Widget build(BuildContext context) {
    return RotationTransition(
      turns: menuButtonController.drive(Tween(begin: 1.0, end: 0.75)),
      child: IconButton(
        tooltip: hasMenuTapped ? 'Close navigation' : 'Open navigation',
        onPressed: onPressed,
        color: AppColors.kBlack,
        iconSize: MediaQuery.sizeOf(context).width < 768 ? 28 : 40,
        icon: Icon(
          hasMenuTapped
              ? const IconData(0xe9d9, fontFamily: 'AtlasMenu')
              : const IconData(0xea37, fontFamily: 'AtlasMenu'),
        ),
      ),
    );
  }
}
