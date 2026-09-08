import 'package:flutter/material.dart';
import '../../app/configs/colors.dart';
import '../../app/configs/portfolio_data.dart';
import '../../app/route/routes.dart';
import '../../utils/portfolio_actions.dart';
import '../../widgets/animated_text_slide_box_transition.dart';
import '../../widgets/custom_button.dart';

class IntroductionPage extends StatefulWidget {
  const IntroductionPage({super.key, required this.onTapSeeMyWorks});

  final VoidCallback onTapSeeMyWorks;

  @override
  State<IntroductionPage> createState() => _IntroductionPageState();
}

class _IntroductionPageState extends State<IntroductionPage>
    with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1800),
  )..forward();
  bool _hovered = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _line(String text, {double size = 17, bool bold = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: AnimatedTextSlideBoxTransition(
        controller: _controller,
        text: text,
        coverColor: AppColors.kPrimary,
        textStyle: TextStyle(
          fontFamily: 'CascadiaCode',
          fontSize: size,
          height: 1.6,
          fontWeight: bold ? FontWeight.w600 : FontWeight.w400,
        ),
      ),
    );
  }

  Widget _circle(double diameter) {
    return IgnorePointer(
      child: SizedBox.square(
        dimension: diameter,
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, _) {
            final value = MediaQuery.disableAnimationsOf(context)
                ? 1.0
                : _controller.value;
            return Stack(
              children: [
                Transform.scale(
                  scale: Curves.easeOutCubic.transform(value),
                  child: Container(
                    decoration: const BoxDecoration(
                      color: AppColors.kSecondary,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
                Transform.scale(
                  scale: const Interval(0.25, 1, curve: Curves.easeOutCubic)
                      .transform(value),
                  alignment: Alignment.bottomRight,
                  child: Container(
                    margin: EdgeInsets.only(left: diameter * 0.2),
                    decoration: const BoxDecoration(
                      color: AppColors.kPrimary,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final desktop = size.width >= 1024;
    final padding = size.width < 768 ? 24.0 : size.width * 0.08;
    return Container(
      constraints: BoxConstraints(minHeight: size.height),
      padding: EdgeInsets.fromLTRB(padding, 144, padding, 70),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1280),
          child: Stack(
            children: [
              Positioned(top: 0, left: 0, child: _circle(100)),
              Positioned(top: 110, right: 0, child: _circle(50)),
              Positioned(bottom: 12, left: 80, child: _circle(38)),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 65),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final copy = Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _line('Hi,', size: desktop ? 60 : 42, bold: true),
                        _line("- I'm ${PortfolioData.profile.name}!",
                            size: desktop ? 22 : 19, bold: true),
                        _line('- Software Engineer / Flutter Developer',
                            size: desktop ? 18 : 15),
                        _line('- Building mobile applications with Flutter',
                            size: desktop ? 17 : 15),
                        _line('- Android / Kotlin · Java / Spring Boot',
                            size: desktop ? 17 : 15),
                        _line('- Sydney, Australia', size: desktop ? 17 : 15),
                        const SizedBox(height: 26),
                        Wrap(
                          spacing: 18,
                          runSpacing: 16,
                          children: [
                            CustomButton(
                              label: 'See My Work',
                              icon: Icons.arrow_forward,
                              onPressed: widget.onTapSeeMyWorks,
                            ),
                            CustomButton(
                              label: 'Contact Me',
                              icon: Icons.mail_outline,
                              onPressed: () =>
                                  Navigator.pushNamed(context, Routes.contact),
                            ),
                            CustomButton(
                              label: 'Download Resume',
                              icon: Icons.download_outlined,
                              onPressed: () => PortfolioActions.resume(context),
                            ),
                          ],
                        ),
                      ],
                    );
                    final portraitWidth = desktop
                        ? (constraints.maxWidth * 0.28).clamp(240.0, 340.0)
                        : constraints.maxWidth.clamp(0.0, 310.0);
                    final portrait = MouseRegion(
                      onEnter: (_) => setState(() => _hovered = true),
                      onExit: (_) => setState(() => _hovered = false),
                      child: SizedBox(
                        width: portraitWidth,
                        height: portraitWidth * 1.3,
                        child: Stack(
                          children: [
                            AnimatedPositioned(
                              duration: const Duration(milliseconds: 300),
                              left: _hovered ? 20 : 0,
                              top: _hovered ? 20 : 0,
                              width: portraitWidth - 20,
                              height: portraitWidth * 1.3 - 20,
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(width: 3),
                                  boxShadow: const [
                                    BoxShadow(
                                      color: AppColors.kSecondary,
                                      blurRadius: 18,
                                      blurStyle: BlurStyle.outer,
                                      spreadRadius: 2,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Positioned.fill(
                              left: 20,
                              top: 20,
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.asset(
                                  'assets/images/picture.jpeg',
                                  fit: BoxFit.cover,
                                  alignment: Alignment.topCenter,
                                  semanticLabel: 'Nabin Shrestha',
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                    return desktop
                        ? Row(
                            children: [
                              Expanded(child: copy),
                              const SizedBox(width: 55),
                              portrait,
                            ],
                          )
                        : Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              copy,
                              const SizedBox(height: 50),
                              Center(child: portrait),
                            ],
                          );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
