import 'package:material_ui/material_ui.dart';

import '../../app/configs/colors.dart';
import '../../app/data/model/portfolio_models.dart';
import '../../widgets/portfolio_widgets.dart';

/// Only confirmed sections appear; editorial TODOs stay in the data/docs.
class ProjectCaseStudyContent extends StatelessWidget {
  const ProjectCaseStudyContent({super.key, required this.study});

  final ProjectCaseStudy study;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          study.focus.toUpperCase(),
          style: const TextStyle(
            fontSize: 12,
            letterSpacing: 1.4,
            color: AppColors.grey700,
            height: 1.6,
          ),
        ),
        const SizedBox(height: 24),
        for (final entry in study.sections.indexed)
          Padding(
            padding: const EdgeInsets.only(bottom: 32),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final heading = Semantics(
                  header: true,
                  child: Text(
                    '${(entry.$1 + 1).toString().padLeft(2, '0')} / ${entry.$2.title}',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      height: 1.5,
                    ),
                  ),
                );
                final body = entry.$2.body != null
                    ? Text(entry.$2.body!, style: portfolioBodyStyle)
                    : PortfolioBulletList(entry.$2.bullets);
                if (constraints.maxWidth < 760 ||
                    MediaQuery.textScalerOf(context).scale(1) > 1.3) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [heading, const SizedBox(height: 14), body],
                  );
                }
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(width: 230, child: heading),
                    const SizedBox(width: 32),
                    Expanded(child: body),
                  ],
                );
              },
            ),
          ),
      ],
    );
  }
}
