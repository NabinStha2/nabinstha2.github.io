import 'package:material_ui/material_ui.dart';

import '../app/configs/colors.dart';

/// Outlined action with the original offset sage shadow.
class CustomButton extends StatefulWidget {
  const CustomButton({
    super.key,
    required this.label,
    this.bgColor = AppColors.kPrimary,
    this.foregroundColor = AppColors.kBlack,
    this.shadowColor,
    required this.onPressed,
    this.icon,
    this.iconWidget,
  }) : assert(
         (icon == null) != (iconWidget == null),
         'Provide either icon or iconWidget.',
       );

  final String label;
  final Color bgColor;
  final Color foregroundColor;
  final Color? shadowColor;
  final VoidCallback onPressed;
  final IconData? icon;
  final Widget? iconWidget;

  @override
  State<CustomButton> createState() => _CustomButtonState();
}

class _CustomButtonState extends State<CustomButton> {
  bool _hovered = false;
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    final active = _hovered || _focused;
    return Padding(
      padding: const EdgeInsets.only(right: 8, bottom: 8),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: widget.shadowColor ?? AppColors.kSecondary,
              offset: active ? Offset.zero : const Offset(6, 6),
            ),
          ],
        ),
        child: OutlinedButton(
          onPressed: widget.onPressed,
          onHover: (value) => setState(() => _hovered = value),
          onFocusChange: (value) => setState(() => _focused = value),
          style: OutlinedButton.styleFrom(
            foregroundColor: widget.foregroundColor,
            backgroundColor: widget.bgColor,
            side: BorderSide(color: widget.foregroundColor),
            shape: const RoundedRectangleBorder(),
            minimumSize: const Size(0, 48),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            textStyle: const TextStyle(
              fontFamily: 'CascadiaCode',
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Flexible(child: Text(widget.label.toUpperCase())),
              const SizedBox(width: 12),
              IconTheme.merge(
                data: const IconThemeData(size: 18),
                child: widget.iconWidget ?? Icon(widget.icon),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
