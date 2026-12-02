import 'package:material_ui/material_ui.dart';

import '../../app/configs/portfolio_data.dart';
import '../../widgets/portfolio_widgets.dart';

class ExperienceListPage extends StatelessWidget {
  const ExperienceListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PortfolioSectionFrame(
      eyebrow: 'Experience',
      title: "Where I've worked.",
      child: Column(
        children: [
          for (var i = 0; i < PortfolioData.experiences.length; i++)
            PortfolioEntry(
              number: i + 1,
              label: PortfolioData.experiences[i].period,
              title: PortfolioData.experiences[i].company,
              subtitle: PortfolioData.experiences[i].role,
              body: PortfolioBulletList(
                PortfolioData.experiences[i].responsibilities,
              ),
            ),
        ],
      ),
    );
  }
}
