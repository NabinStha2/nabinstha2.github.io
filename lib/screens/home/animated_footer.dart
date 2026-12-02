import 'package:material_ui/material_ui.dart';
import 'package:flutter/foundation.dart';
import 'package:url_launcher/link.dart';

import '../../utils/portfolio_actions.dart';
import '../../app/configs/portfolio_data.dart';

import '../../app/configs/colors.dart';
import '../../app/configs/data.dart';
import '../../app/route/routes.dart';
import '../../widgets/animated_bubble_button.dart';
import '../../widgets/custom_slider.dart';
import '../../widgets/scroll_reveal.dart';
import 'socials.dart';

class AnimatedFooter extends StatelessWidget {
  const AnimatedFooter({
    super.key,
    this.height,
    this.width,
    this.backgroundColor = AppColors.kBlack,
  });

  final double? width;
  final double? height;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    final screen = MediaQuery.sizeOf(context);
    return ScrollReveal(
      builder: (context, controller) => SizedBox(
        width: width ?? double.infinity,
        child: Stack(
          children: [
            Positioned.fill(
              child: LayoutBuilder(
                builder: (context, constraints) => Column(
                  children: [
                    for (var index = 0; index < 3; index++)
                      Expanded(
                        child: CustomSlider(
                          width: constraints.maxWidth,
                          height: constraints.maxHeight / 3,
                          color: backgroundColor,
                          animation: controller,
                          interval: Interval(index * 0.12, 0.65 + index * 0.12),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            FadeTransition(
              opacity: controller.drive(
                CurveTween(curve: const Interval(0.7, 1)),
              ),
              child: Container(
                width: width ?? double.infinity,
                constraints: BoxConstraints(
                  minHeight: height ?? (screen.height * 0.7).clamp(460, 720),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 76,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        Image.asset(
                          'assets/images/circle.png',
                          height: 150,
                          width: 150,
                          color: AppColors.kWhite.withValues(alpha: 0.25),
                          excludeFromSemantics: true,
                        ),
                        Text(
                          "Let's work together.",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: AppColors.kWhite,
                            fontFamily: 'CascadiaCode',
                            fontSize: screen.width < 768 ? 30 : 54,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 32),
                    const Text(
                      'Have a role in mind? Let’s talk.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: AppColors.kWhite, fontSize: 16),
                    ),
                    const SizedBox(height: 20),
                    AnimatedBubbleButton(
                      title: 'SAY HELLO',
                      targetWidth: 180,
                      onTap: () => Navigator.pushNamed(context, Routes.contact),
                    ),
                    const SizedBox(height: 24),
                    TextButton(
                      onPressed: () => PortfolioActions.email(context),
                      child: Text(
                        PortfolioData.profile.email,
                        style: const TextStyle(color: AppColors.kWhite),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Socials(socialData: Data.socialData),
                    const SizedBox(height: 28),
                    Text(
                      '© ${DateTime.now().year} Nabin Shrestha · Built with Flutter',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: AppColors.kWhite,
                        fontSize: 12,
                        height: 1.7,
                      ),
                    ),
                    if (kIsWeb) ...[
                      const SizedBox(height: 12),
                      Link(
                        uri: PortfolioActions.textProfileUri,
                        builder: (context, followLink) => TextButton.icon(
                          onPressed: followLink,
                          style: TextButton.styleFrom(
                            foregroundColor: AppColors.kWhite,
                          ),
                          icon: const Icon(Icons.article_outlined, size: 16),
                          label: const Text('Read lightweight profile'),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
