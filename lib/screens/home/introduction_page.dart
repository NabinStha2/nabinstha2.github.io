import 'package:material_ui/material_ui.dart';

import '../../app/configs/colors.dart';
import '../../app/configs/motion.dart';
import '../../app/configs/portfolio_data.dart';
import '../../app/route/routes.dart';
import '../../utils/portfolio_actions.dart';
import '../../widgets/animated_text_slide_box_transition.dart';
import '../../widgets/custom_button.dart';
import 'developer_visual.dart';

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
    duration: PortfolioMotion.reveal,
  )..forward();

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
                  scale: const Interval(
                    0.25,
                    1,
                    curve: Curves.easeOutCubic,
                  ).transform(value),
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
      constraints: BoxConstraints(
        minHeight: desktop ? size.height.clamp(650, 900) : 0,
      ),
      padding: EdgeInsets.fromLTRB(padding, desktop ? 140 : 112, padding, 56),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1280),
          child: Stack(
            children: [
              Positioned(top: 0, left: 0, child: _circle(60)),
              Positioned(top: 110, right: 0, child: _circle(50)),
              Positioned(bottom: 12, left: 80, child: _circle(38)),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 40),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final copy = Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _line("Hi, I'm", size: 16),
                        Semantics(
                          header: true,
                          child: _line(
                            PortfolioData.profile.name,
                            size: desktop ? 46 : 34,
                            bold: true,
                          ),
                        ),
                        _line(
                          PortfolioData.profile.role,
                          size: desktop ? 26 : 22,
                          bold: true,
                        ),
                        const SizedBox(height: 8),
                        _line(
                          PortfolioData.profile.introduction,
                          size: desktop ? 17 : 16,
                        ),
                        const SizedBox(height: 12),
                        _line('Sydney, Australia · Mobile & backend', size: 13),
                        _line(
                          'Open to software engineering opportunities',
                          size: 13,
                        ),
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
                    final visualWidth = desktop
                        ? (constraints.maxWidth * 0.32).clamp(280.0, 380.0)
                        : constraints.maxWidth.clamp(0.0, 380.0);
                    final visual = SizedBox(
                      width: visualWidth,
                      child: DeveloperVisual(animation: _controller),
                    );
                    return desktop
                        ? Row(
                            children: [
                              Expanded(child: copy),
                              const SizedBox(width: 55),
                              visual,
                            ],
                          )
                        : Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              copy,
                              const SizedBox(height: 50),
                              Center(child: visual),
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
