import 'package:material_ui/material_ui.dart';
import 'package:my_portfolio/app/configs/dimensions.dart';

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
  bool _isFocused = false;
  AnimationController? _ownedController;

  AnimationController get _controller =>
      widget.controller ??
      (_ownedController ??= AnimationController(
        vsync: this,
        duration: widget.duration,
      ));

  bool get _active => (widget.hovering ?? _isHovering) || _isFocused;

  @override
  void didUpdateWidget(AnimatedBubbleButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    _ownedController?.duration = widget.duration;
  }

  @override
  void dispose() {
    // Never dispose a controller supplied by a parent, even if it changes.
    _ownedController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final buttonStyle =
        widget.titleStyle ??
        context.bodyMedium.copyWith(
          color: AppColors.accentColor,
          fontSize: s16,
          fontWeight: FontWeight.w500,
        );
    final reducedMotion = MediaQuery.disableAnimationsOf(context);
    final offsetAnimation =
        widget.offsetAnimation ??
        Tween<Offset>(
          begin: widget.startOffset,
          end: widget.targetOffset,
        ).chain(CurveTween(curve: widget.curve)).animate(_controller);
    return MouseRegion(
      onEnter: widget.controlsOwnAnimation ? (e) => _mouseEnter(true) : null,
      onExit: widget.controlsOwnAnimation ? (e) => _mouseEnter(false) : null,
      child: SlideTransition(
        position: reducedMotion
            ? const AlwaysStoppedAnimation(Offset.zero)
            : offsetAnimation,
        child: InkWell(
          borderRadius: widget.startBorderRadius.resolve(
            Directionality.of(context),
          ),
          hoverColor: Colors.transparent,
          onFocusChange: (focused) {
            if (!mounted || _isFocused == focused) return;
            setState(() => _isFocused = focused);
            _updateAnimation();
          },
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
                        duration: reducedMotion
                            ? Duration.zero
                            : widget.duration,
                        width: _active
                            ? constraints.maxWidth
                            : widget.startWidth.clamp(0, constraints.maxWidth),
                        decoration: BoxDecoration(
                          color: widget.color,
                          borderRadius: _active
                              ? (widget.endBorderRadius ??
                                    widget.startBorderRadius)
                              : widget.startBorderRadius,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 14,
                      ),
                      child:
                          widget.child ??
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Flexible(
                                child: Text(
                                  widget.title,
                                  textAlign: TextAlign.center,
                                  style: buttonStyle,
                                ),
                              ),
                              horizontalSpaceSmall,
                              Icon(
                                Icons.arrow_right_alt,
                                color: widget.imageColor,
                              ),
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
    if (!mounted || _isHovering == hovering) return;
    setState(() => _isHovering = hovering);
    _updateAnimation();
  }

  void _updateAnimation() {
    if (!widget.controlsOwnAnimation || widget.onTap == null) return;
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.value = _active ? 1 : 0;
    } else if (_active) {
      _controller.forward();
    } else {
      _controller.reverse();
    }
  }
}
