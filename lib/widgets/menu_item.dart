import 'package:material_ui/material_ui.dart';

import '../app/configs/colors.dart';
import '../app/configs/motion.dart';

class MenuItem extends StatelessWidget {
  const MenuItem({
    super.key,
    required this.label,
    this.isHovered = false,
    this.isSelected = false,
    required this.index,
    required this.height,
    required this.onTap,
  });

  final String label;
  final bool isHovered;
  final bool isSelected;
  final int index;
  final double height;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final compact = MediaQuery.sizeOf(context).width < 768;
    final highlighted = isHovered || isSelected;
    final duration = MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : PortfolioMotion.hover;
    return Semantics(
      selected: isSelected,
      child: ConstrainedBox(
        constraints: BoxConstraints(minHeight: height),
        child: InkWell(
          onTap: onTap,
          focusColor: AppColors.grey300,
          mouseCursor: SystemMouseCursors.click,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              children: [
                AnimatedContainer(
                  duration: duration,
                  curve: Curves.easeInOut,
                  width: highlighted ? (compact ? 24 : 48) : 0,
                  height: 2,
                  color: AppColors.kBlack,
                ),
                const SizedBox(width: 16),
                Text(
                  (index + 1).toString().padLeft(2, '0'),
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.grey600,
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: AnimatedDefaultTextStyle(
                    duration: duration,
                    style: TextStyle(
                      fontFamily: 'CascadiaCode',
                      fontSize: compact ? 24 : 36,
                      fontWeight: FontWeight.w600,
                      color: highlighted ? AppColors.kBlack : AppColors.grey700,
                    ),
                    child: Text(label),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
