import 'package:flutter/material.dart';
import 'package:my_portfolio/app/configs/dimensions.dart';
import 'package:my_portfolio/app/configs/icons.dart';
import 'package:my_portfolio/app/extensions/extensions.dart';

import '../app/configs/colors.dart';

class AnimatedBubbleButton extends StatefulWidget {
  const AnimatedBubbleButton({
    super.key,
    this.child,
    this.title = '',
    this.titleStyle,
    this.startWidth = 50,
    this.height = 50,
    this.targetWidth = 150,
    this.startBorderRadius = const BorderRadius.all(Radius.circular(80.0)),
    this.endBorderRadius,
    this.curve = Curves.easeIn,
    this.color = AppColors.black100,
    this.imageColor = AppColors.accentColor,
    this.offsetAnimation,
    this.duration = const Duration(milliseconds: 300),
    this.onTap,
    this.hovering,
    this.startOffset = const Offset(0, 0),
    this.targetOffset = const Offset(0.1, 0),
    this.controller,
    this.controlsOwnAnimation = true,
  });

  final String title;
  final TextStyle? titleStyle;
  final double height;
  final double startWidth;
  final double targetWidth;
  final Color color;
  final Color imageColor;
  final Curve curve;
  final Duration duration;
  final Widget? child;
  final BorderRadiusGeometry startBorderRadius;
  final Animation<Offset>? offsetAnimation;
  final Offset startOffset;
  final Offset targetOffset;
  final GestureTapCallback? onTap;
  final BorderRadiusGeometry? endBorderRadius;
  final bool? hovering;
  // prevents button from animating on mouse enter and exit
  final bool controlsOwnAnimation;
  final AnimationController? controller;

  @override
  State<AnimatedBubbleButton> createState() => _AnimatedBubbleButtonState();
}

class _AnimatedBubbleButtonState extends State<AnimatedBubbleButton>
    with SingleTickerProviderStateMixin {
  bool _isHovering = false;
  late AnimationController _controller;
  late Animation<Offset> _offsetAnimation;

  @override
  void initState() {
    _controller = widget.controller ??
        AnimationController(
          vsync: this,
          duration: widget.duration,
        );

    _offsetAnimation = widget.offsetAnimation ??
        Tween<Offset>(
          begin: widget.startOffset,
          end: widget.targetOffset,
        ).animate(CurvedAnimation(parent: _controller, curve: widget.curve));
    super.initState();
  }

  @override
  void dispose() {
    if (widget.controller == null) _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final buttonStyle = widget.titleStyle ??
        context.bodyMedium.copyWith(
          color: AppColors.accentColor,
          fontSize: s16,
          fontWeight: FontWeight.w500,
        );
    final reducedMotion = MediaQuery.disableAnimationsOf(context);
    return MouseRegion(
      onEnter: widget.controlsOwnAnimation ? (e) => _mouseEnter(true) : null,
      onExit: widget.controlsOwnAnimation ? (e) => _mouseEnter(false) : null,
      child: SlideTransition(
        position: reducedMotion
            ? const AlwaysStoppedAnimation(Offset.zero)
            : _offsetAnimation,
        child: InkWell(
          borderRadius:
              widget.startBorderRadius.resolve(Directionality.of(context)),
          hoverColor: Colors.transparent,
          onTap: widget.onTap,
          child: SizedBox(
            width: widget.targetWidth,
            child: LayoutBuilder(
              builder: (context, constraints) => ConstrainedBox(
                constraints: BoxConstraints(minHeight: widget.height),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Positioned(
                      left: 0,
                      top: 0,
                      bottom: 0,
                      child: AnimatedContainer(
                        duration:
                            reducedMotion ? Duration.zero : widget.duration,
                        width: (widget.hovering ?? _isHovering)
                            ? constraints.maxWidth
                            : widget.startWidth.clamp(0, constraints.maxWidth),
                        decoration: BoxDecoration(
                          color: widget.color,
                          borderRadius: (widget.hovering ?? _isHovering)
                              ? (widget.endBorderRadius ??
                                  widget.startBorderRadius)
                              : widget.startBorderRadius,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 14),
                      child: widget.child ??
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Flexible(
                                  child: Text(widget.title,
                                      textAlign: TextAlign.center,
                                      style: buttonStyle)),
                              horizontalSpaceSmall,
                              Icon(kiArrowForward, color: widget.imageColor),
                            ],
                          ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _mouseEnter(bool hovering) {
    if (hovering) {
      setState(() {
        _isHovering = hovering;
        _controller.forward();
      });
    } else {
      setState(() {
        _isHovering = hovering;
        _controller.reverse();
      });
    }
  }
}
