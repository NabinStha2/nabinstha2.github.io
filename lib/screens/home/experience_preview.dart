import 'package:material_ui/material_ui.dart';

import '../../app/configs/colors.dart';
import '../../app/configs/portfolio_data.dart';
import '../../app/route/routes.dart';
import '../../widgets/portfolio_widgets.dart';

/// A scan-friendly path to employment history without opening the menu.
class ExperiencePreview extends StatelessWidget {
  const ExperiencePreview({super.key});

  @override
  Widget build(BuildContext context) {
    return PortfolioSectionFrame(
      eyebrow: 'Professional background',
      title: 'Experience behind the work.',
      description: 'Mobile development, API integrations, reusable interfaces, and application delivery.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          LayoutBuilder(
            builder: (context, constraints) {
              final columns = constraints.maxWidth >= 850 ? 3 : 1;
              final cardWidth =
                  (constraints.maxWidth - (columns - 1) * 28) / columns;
              return Wrap(
                spacing: 28,
                runSpacing: 28,
                children: [
                  for (final experience in PortfolioData.experiences)
                    SizedBox(
                      width: cardWidth,
                      child: DecoratedBox(
                        decoration: const BoxDecoration(
                          border: Border(
                            top: BorderSide(color: AppColors.grey300),
                          ),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.only(top: 22),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                experience.period,
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: AppColors.grey700,
                                ),
                              ),
                              const SizedBox(height: 12),
                              Text(
                                experience.role,
                                style: const TextStyle(
                                  fontFamily: 'CascadiaCode',
                                  fontSize: 20,
                                  height: 1.4,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Text(
                                experience.company,
                                style: portfolioBodyStyle,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
          const SizedBox(height: 28),
          TextButton.icon(
            onPressed: () => Navigator.pushNamed(context, Routes.experience),
            icon: const Icon(Icons.arrow_forward),
            label: const Text('Explore my experience'),
            style: TextButton.styleFrom(foregroundColor: AppColors.kBlack),
          ),
        ],
      ),
    );
  }
}
