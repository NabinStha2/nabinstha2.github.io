import 'package:flutter/material.dart';
import '../app/configs/colors.dart';
import 'animated_text_slide_box_transition.dart';
import 'scroll_reveal.dart';

/// Content framing follows the original numbered, open-layout sections.
class PortfolioSectionFrame extends StatelessWidget {
  const PortfolioSectionFrame({
    required this.eyebrow,
    required this.title,
    required this.child,
    this.description,
    super.key,
  });

  final String eyebrow;
  final String title;
  final String? description;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: width < 768 ? 24 : width * 0.1,
        vertical: width < 768 ? 60 : 90,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ScrollReveal(
                builder: (context, controller) => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      eyebrow.toUpperCase(),
                      style: const TextStyle(
                        color: AppColors.grey600,
                        fontSize: 12,
                        letterSpacing: 2,
                      ),
                    ),
                    const SizedBox(height: 20),
                    AnimatedTextSlideBoxTransition(
                      controller: controller,
                      text: title,
                      coverColor: AppColors.kPrimary,
                      textStyle: TextStyle(
                        fontFamily: 'CascadiaCode',
                        fontSize: width < 768 ? 28 : 42,
                        fontWeight: FontWeight.w600,
                        height: 1.35,
                      ),
                    ),
                    if (description != null) ...[
                      const SizedBox(height: 26),
                      Text(description!, style: portfolioBodyStyle),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 54),
              child,
            ],
          ),
        ),
      ),
    );
  }
}

const portfolioBodyStyle = TextStyle(
  fontFamily: 'CascadiaCode',
  fontSize: 16,
  color: AppColors.grey700,
  height: 1.8,
  fontWeight: FontWeight.w400,
);

class PortfolioEntry extends StatelessWidget {
  const PortfolioEntry({
    super.key,
    required this.number,
    required this.label,
    required this.title,
    required this.body,
    this.subtitle,
  });

  final int number;
  final String label;
  final String title;
  final String? subtitle;
  final Widget body;

  @override
  Widget build(BuildContext context) {
    return ScrollReveal(
      builder: (context, controller) => LayoutBuilder(
        builder: (context, constraints) {
          final wide = constraints.maxWidth >= 850;
          final meta = Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '/${number.toString().padLeft(2, '0')}',
                style: const TextStyle(fontSize: 12, letterSpacing: 2),
              ),
              const SizedBox(height: 14),
              Text(
                label.toUpperCase(),
                style: const TextStyle(
                  fontSize: 12,
                  color: AppColors.grey600,
                  height: 1.8,
                ),
              ),
            ],
          );
          final content = Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AnimatedTextSlideBoxTransition(
                controller: controller,
                text: title,
                coverColor: AppColors.kPrimary,
                textStyle: TextStyle(
                  fontFamily: 'CascadiaCode',
                  fontSize: wide ? 30 : 23,
                  fontWeight: FontWeight.w600,
                  height: 1.4,
                ),
              ),
              if (subtitle != null) ...[
                const SizedBox(height: 14),
                Text(subtitle!, style: portfolioBodyStyle),
              ],
              const SizedBox(height: 26),
              FadeTransition(
                opacity: controller.drive(
                  CurveTween(curve: const Interval(0.45, 1)),
                ),
                child: body,
              ),
            ],
          );
          return Container(
            width: double.infinity,
            padding: const EdgeInsets.only(top: 32, bottom: 48),
            decoration: const BoxDecoration(
              border: Border(top: BorderSide(color: AppColors.kBlack12)),
            ),
            child: wide
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(width: constraints.maxWidth * 0.23, child: meta),
                      const SizedBox(width: 38),
                      Expanded(child: content),
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      meta,
                      const SizedBox(height: 22),
                      content,
                    ],
                  ),
          );
        },
      ),
    );
  }
}

class PortfolioBulletList extends StatelessWidget {
  const PortfolioBulletList(this.items, {super.key});

  final List<String> items;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final item in items)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.only(top: 8),
                  child: Icon(Icons.play_arrow_outlined, size: 13),
                ),
                const SizedBox(width: 12),
                Expanded(child: Text(item, style: portfolioBodyStyle)),
              ],
            ),
          ),
      ],
    );
  }
}
