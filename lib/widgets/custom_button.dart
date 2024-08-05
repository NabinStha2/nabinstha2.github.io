import 'package:flutter/material.dart';
import 'package:my_portfolio/widgets/responsive_builder.dart';

import '../app/configs/colors.dart';
import '../app/configs/dimensions.dart';

class CustomButton extends StatefulWidget {
  const CustomButton({
    super.key,
    required this.label,
    this.bgColor = AppColors.kWhite,
    this.foregroundColor = AppColors.kBlack,
    this.shadowColor,
    required this.onPressed,
    required this.icon,
  });

  final String label;
  final Color bgColor;
  final Color foregroundColor;
  final Color? shadowColor;
  final VoidCallback onPressed;
  final IconData icon;

  @override
  State<CustomButton> createState() => _CustomButtonState();
}

class _CustomButtonState extends State<CustomButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final labelStyle = ResponsiveBuilder.getSize(
      context: context,
      mobileSize: Theme.of(context).textTheme.bodySmall,
      tabletSize: Theme.of(context).textTheme.bodyMedium,
      desktopSize: Theme.of(context).textTheme.bodyLarge,
    );
    return GestureDetector(
      onTap: widget.onPressed,
      child: MouseRegion(
        onHover: (PointerEvent event) {
          setState(() {
            _isHovered = true;
          });
        },
        onExit: (PointerEvent event) {
          setState(() {
            _isHovered = false;
          });
        },
        child: Stack(
          fit: StackFit.loose,
          alignment: Alignment.topLeft,
          children: <Widget>[
            AnimatedPositioned(
              left: _isHovered ? s8 : s0,
              bottom: _isHovered ? s8 : s0,
              duration: const Duration(milliseconds: d300),
              child: Container(
                padding: EdgeInsets.symmetric(
                  vertical: ResponsiveBuilder.getSize(
                    context: context,
                    mobileSize: s6,
                    tabletSize: s6,
                    desktopSize: s14,
                  ),
                  horizontal: ResponsiveBuilder.getSize(
                    context: context,
                    mobileSize: s24,
                    tabletSize: s24,
                    desktopSize: s42,
                  ),
                ),
                decoration: BoxDecoration(
                  color: widget.shadowColor ?? AppColors.kSecondary,
                  border: Border.all(
                    color: widget.shadowColor ?? AppColors.kSecondary,
                  ),
                ),
                child: Center(
                  child: Row(
                    children: <Widget>[
                      Text(
                        widget.label.toUpperCase(),
                        style: labelStyle?.copyWith(
                          color: widget.shadowColor ?? AppColors.kSecondary,
                        ),
                      ),
                      customSpace(w: _isHovered ? s10 : s5),
                      Icon(
                        widget.icon,
                        color: widget.shadowColor ?? AppColors.kSecondary,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Container(
              margin: const EdgeInsets.only(left: s8, bottom: s8),
              padding: EdgeInsets.symmetric(
                vertical: ResponsiveBuilder.getSize(
                  context: context,
                  mobileSize: s6,
                  tabletSize: s6,
                  desktopSize: s14,
                ),
                horizontal: ResponsiveBuilder.getSize(
                  context: context,
                  mobileSize: s24,
                  tabletSize: s24,
                  desktopSize: s42,
                ),
              ),
              decoration: BoxDecoration(
                border: Border.all(
                  color: widget.foregroundColor,
                ),
              ),
              child: Center(
                child: Row(
                  children: [
                    Text(
                      widget.label.toUpperCase(),
                      style: labelStyle,
                    ),
                    AnimatedContainer(
                      width: _isHovered ? s10 : s5,
                      duration: const Duration(milliseconds: d300),
                      curve: Curves.easeInOut,
                    ),
                    Icon(
                      widget.icon,
                    ),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
