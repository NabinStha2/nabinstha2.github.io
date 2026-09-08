import 'package:flutter/material.dart';
import '../app/configs/colors.dart';

class MenuItem extends StatelessWidget {
  const MenuItem({
    super.key,
    required this.label,
    this.isHovered = false,
    required this.index,
    required this.height,
    required this.onTap,
  });

  final String label;
  final bool isHovered;
  final int index;
  final double height;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final compact = MediaQuery.sizeOf(context).width < 768;
    return ConstrainedBox(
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
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeInOut,
                width: isHovered ? (compact ? 24 : 80) : 0,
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
                  duration: const Duration(milliseconds: 200),
                  style: TextStyle(
                    fontFamily: 'CascadiaCode',
                    fontSize: compact ? 24 : (isHovered ? 44 : 36),
                    fontWeight: FontWeight.w600,
                    color: isHovered ? AppColors.kBlack : AppColors.grey700,
                  ),
                  child: Text(label),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
